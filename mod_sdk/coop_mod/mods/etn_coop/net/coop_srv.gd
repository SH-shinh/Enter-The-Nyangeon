extends RefCounted

## CoopSrvResolver：用 DNS-over-HTTPS 解析 SRV 记录。
##
## 为什么不用系统解析器：Godot 的 IP/WebSocketPeer 只做 A/AAAA 查询，没有 SRV。
## 这里用 HTTPClient 轮询 DoH JSON 接口（无需 SceneTree，可在 MultiplayerPeer._poll 里驱动）。
##
## 约定：给定玩家填写的域名，查询 "_etn._tcp.<域名>"，取最低优先级、按权重随机选一条，
## 返回 {host, port}。查询失败/超时/无记录时返回 ok=false，调用方回退到原始地址。

const DEFAULT_SERVICE: String = "_etn._tcp"
# 依次尝试的 DoH 端点（域名 + 路径），第一个失败自动尝试下一个。
# 两家都支持 JSON 格式；aliyun 为主、360 为备（国内可达性都经过验证）。
const DOH_ENDPOINTS: Array = [
	["dns.alidns.com", "/resolve"],
	["doh.360.cn", "/query"],
]
const CONNECT_TIMEOUT_MSEC: int = 4000
const CACHE_TTL_MSEC: int = 300000

# 解析结果缓存：domain -> {"host", "port", "expires"}
static var _cache: Dictionary = {}

var _client: HTTPClient = null
var _state: int = 0  # 0=idle 1=connecting 2=requesting 3=done 4=failed
var _endpoint: int = 0
var _domain: String = ""
var _service: String = DEFAULT_SERVICE
var _deadline_msec: int = 0
var _body: String = ""
var _result: Dictionary = {"ok": false, "host": "", "port": 0, "error": "idle"}


## 开始解析。domain 为玩家填写的域名（不要带端口）。
func start(
	domain: String, service: String = DEFAULT_SERVICE, timeout_msec: int = CONNECT_TIMEOUT_MSEC
) -> void:
	_domain = domain.strip_edges().trim_suffix(".")
	_service = service if service != "" else DEFAULT_SERVICE
	_deadline_msec = Time.get_ticks_msec() + maxi(1000, timeout_msec)

	var cache_key: String = _service + "." + _domain
	var cached = _cache.get(cache_key, null)
	if cached is Dictionary and int(cached.get("expires", 0)) > Time.get_ticks_msec():
		_result = {
			"ok": true, "host": str(cached["host"]), "port": int(cached["port"]), "error": ""
		}
		_state = 3
		return

	_state = 1
	_endpoint = 0
	_body = ""
	_result = {"ok": false, "host": "", "port": 0, "error": "pending"}
	_open_endpoint()


## 每帧调用；返回 true 表示已有结果（成功或失败），可读取 result()。
func poll() -> bool:
	if _state == 3 or _state == 4:
		return true
	if _state == 0:
		return true
	if Time.get_ticks_msec() > _deadline_msec:
		_fail("timeout")
		return true
	if _client == null:
		_fail("client unavailable")
		return true

	var err: int = _client.poll()
	if err != OK and err != ERR_BUSY:
		# 服务器读完 body 就断开时，poll() 会返回 EOF/错误；此时 body 往往已经收全，
		# 必须先解析，不能直接换端点。
		if _state == 2 and not _body.is_empty():
			_parse_answer(_body)
		else:
			_try_next_endpoint()
		return _state == 3 or _state == 4

	var status: int = _client.get_status()
	match status:
		HTTPClient.STATUS_RESOLVING, HTTPClient.STATUS_CONNECTING:
			pass
		HTTPClient.STATUS_CONNECTED:
			if _state == 2 and not _body.is_empty():
				# keep-alive 连接读完 body 后会回到 CONNECTED，此时 body 已完整
				_parse_answer(_body)
			elif _state == 1:
				var path: String = str(DOH_ENDPOINTS[_endpoint][1])
				path += "?name=" + _service + "." + _domain + "&type=SRV"
				var req_err: int = _client.request(
					HTTPClient.METHOD_GET, path, ["accept: application/dns-json"]
				)
				if req_err != OK:
					_try_next_endpoint()
				else:
					_state = 2
		HTTPClient.STATUS_REQUESTING:
			pass
		HTTPClient.STATUS_BODY:
			var chunk: PackedByteArray = _client.read_response_body_chunk()
			if chunk.size() > 0:
				_body += chunk.get_string_from_utf8()
				var total_length: int = _client.get_response_body_length()
				if total_length > 0 and _body.length() >= total_length:
					_parse_answer(_body)
			elif _body.is_empty():
				_fail("empty body")
			else:
				_parse_answer(_body)
		HTTPClient.STATUS_DISCONNECTED:
			# 服务端可能读完 body 就关连接（HTTP/1.0 或 Connection: close），
			# 这时必须先解析已累积的 body，不能直接换端点。
			if _state == 2:
				if _body.is_empty():
					_try_next_endpoint()
				else:
					_parse_answer(_body)
		_:
			if _state == 2:
				_try_next_endpoint()

	return _state == 3 or _state == 4


## 解析结果：{ok, host, port, error}
func result() -> Dictionary:
	return _result


func _open_endpoint() -> void:
	if _endpoint >= DOH_ENDPOINTS.size():
		_fail("all endpoints failed")
		return
	_client = HTTPClient.new()
	var host: String = str(DOH_ENDPOINTS[_endpoint][0])
	var err: int = _client.connect_to_host(host, 443, TLSOptions.client())
	if err != OK:
		_try_next_endpoint()


func _try_next_endpoint() -> void:
	_endpoint += 1
	if _endpoint >= DOH_ENDPOINTS.size():
		_fail("all endpoints failed")
		return
	_state = 1
	_body = ""
	_open_endpoint()


func _fail(reason: String) -> void:
	_result = {"ok": false, "host": "", "port": 0, "error": reason}
	_state = 4
	if _client != null:
		_client.close()


func _parse_answer(text: String) -> void:
	var data = JSON.parse_string(text)
	if not (data is Dictionary):
		_fail("invalid json")
		return
	var answers = data.get("Answer", [])
	if not (answers is Array) or answers.is_empty():
		_fail("no answer")
		return

	# 选最低优先级；同优先级按权重随机（RFC 2782）
	var best_priority: int = 1 << 30
	var candidates: Array = []
	for entry in answers:
		if not (entry is Dictionary):
			continue
		if int(entry.get("type", 0)) != 33:
			continue
		var parts: PackedStringArray = str(entry.get("data", "")).split(" ", false)
		if parts.size() < 4:
			continue
		var priority: int = int(parts[0])
		var weight: int = int(parts[1])
		var port: int = int(parts[2])
		var target: String = String(parts[3]).trim_suffix(".")
		if target == "" or port <= 0 or port > 65535:
			continue
		if priority < best_priority:
			best_priority = priority
			candidates.clear()
		if priority == best_priority:
			candidates.append({"weight": weight, "port": port, "target": target})

	if candidates.is_empty():
		_fail("no srv record")
		return

	var total: int = 0
	for item in candidates:
		total += maxi(1, int(item["weight"]))
	var pick: int = randi() % maxi(1, total)
	var acc: int = 0
	var chosen: Dictionary = candidates[0]
	for item in candidates:
		acc += maxi(1, int(item["weight"]))
		if pick < acc:
			chosen = item
			break

	_result = {"ok": true, "host": str(chosen["target"]), "port": int(chosen["port"]), "error": ""}
	_cache[_service + "." + _domain] = {
		"host": str(chosen["target"]),
		"port": int(chosen["port"]),
		"expires": Time.get_ticks_msec() + CACHE_TTL_MSEC,
	}
	_state = 3
	if _client != null:
		_client.close()
