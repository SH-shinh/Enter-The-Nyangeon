extends RefCounted

## mod 独立本地化：运行时构建 zh_CN/en/pt/vi_VN 四语 coop_* 翻译并注册到 TranslationServer。
## 无需修改本体 CSV，也不依赖导入管线。

const LOCALES: Array[String] = ["zh_CN", "en", "pt", "vi_VN"]

const MESSAGES: Dictionary = {
	"coop_status_extension_preparing": {"zh_CN": "正在准备组网…", "en": "Preparing network…", "pt": "Preparando a rede…", "vi_VN": "Đang chuẩn bị mạng…"},
	"coop_status_extension_ready": {"zh_CN": "组网已就绪，正在建立游戏连接", "en": "Network ready; establishing game connection", "pt": "Rede pronta; conectando ao jogo", "vi_VN": "Mạng sẵn sàng; đang kết nối trò chơi"},
	"coop_status_extension_failed": {"zh_CN": "组网失败，请检查连接设置", "en": "Network setup failed; check connection settings", "pt": "Falha na rede; verifique as configurações", "vi_VN": "Thiết lập mạng thất bại; kiểm tra cài đặt"},
	"coop_title": {"zh_CN": "联机", "en": "CO-OP", "pt": "CO-OP", "vi_VN": "CO-OP"},
	"coop_mode_lan": {"zh_CN": "局域网", "en": "LAN", "pt": "LAN", "vi_VN": "LAN"},
	"coop_mode_lan_label": {"zh_CN": "公网/局域网", "en": "Internet/LAN", "pt": "Internet/LAN", "vi_VN": "Internet/LAN"},
	"coop_mode_relay": {"zh_CN": "中继", "en": "RELAY", "pt": "RELAY", "vi_VN": "RELAY"},
	"coop_mode_dedicated": {"zh_CN": "专用", "en": "DEDICATED", "pt": "DEDICADO", "vi_VN": "RIÊNG"},
	"coop_mode_subtitle_lan": {"zh_CN": "同一局域网或公网直连（房主可开启 UPnP）", "en": "Same LAN or public direct connect (host can enable UPnP)", "pt": "Mesma LAN ou conexão pública direta (host pode ativar UPnP)", "vi_VN": "Cùng LAN hoặc kết nối trực tiếp công khai (chủ phòng bật UPnP)"},
	"coop_mode_subtitle_relay": {"zh_CN": "跨网络中继联机（WebSocket）", "en": "Relay co-op over WebSocket", "pt": "Co-op via relay WebSocket", "vi_VN": "Chơi chung qua relay WebSocket"},
	"coop_mode_subtitle_dedicated": {"zh_CN": "专用服务器（暂不可用）", "en": "Dedicated server (unavailable)", "pt": "Servidor dedicado (indisponível)", "vi_VN": "Máy chủ riêng (không khả dụng)"},
	"coop_host": {"zh_CN": "开服", "en": "HOST", "pt": "HOSPEDAR", "vi_VN": "TẠO PHÒNG"},
	"coop_join": {"zh_CN": "加入", "en": "JOIN", "pt": "ENTRAR", "vi_VN": "THAM GIA"},
	"coop_host_lan_ip_placeholder": {"zh_CN": "IP / 域名", "en": "IP / domain", "pt": "IP / domínio", "vi_VN": "IP / tên miền"},
	"coop_lan_port": {"zh_CN": "端口", "en": "Port", "pt": "Porta", "vi_VN": "Cổng"},
	"coop_share_address": {"zh_CN": "分享地址", "en": "Share address", "pt": "Compartilhar endereço", "vi_VN": "Chia sẻ địa chỉ"},
	"coop_addr_lan": {"zh_CN": "局域网", "en": "LAN", "pt": "LAN", "vi_VN": "LAN"},
	"coop_addr_public": {"zh_CN": "公网", "en": "Internet", "pt": "Internet", "vi_VN": "Internet"},
	"coop_addr_public_unavailable": {"zh_CN": "公网地址暂不可用，请手动填入公网 IP 或改用中继", "en": "Public address unavailable; enter your public IP manually or use relay", "pt": "Endereço público indisponível; informe o IP público ou use relay", "vi_VN": "Địa chỉ công khai không khả dụng; nhập IP công khai hoặc dùng relay"},
	"coop_copied": {"zh_CN": "地址已复制", "en": "Address copied", "pt": "Endereço copiado", "vi_VN": "Đã sao chép địa chỉ"},
	"coop_manual_ip_placeholder": {"zh_CN": "公网 IP / 域名", "en": "Public IP / domain", "pt": "IP público / domínio", "vi_VN": "IP / tên miền công khai"},
	"coop_manual_ip_clear": {"zh_CN": "清除", "en": "Clear", "pt": "Limpar", "vi_VN": "Xóa"},
	"coop_manual_ip_invalid": {"zh_CN": "公网 IP 无效", "en": "Invalid public IP", "pt": "IP público inválido", "vi_VN": "IP công khai không hợp lệ"},
	"coop_upnp_failed_hint": {"zh_CN": "UPnP 自动映射失败，请手动填入公网 IP（或在路由器转发端口 / 改用中继）", "en": "UPnP mapping failed; enter your public IP manually (or forward the port / use relay)", "pt": "Falha no UPnP; informe o IP público manualmente (ou encaminhe a porta / use relay)", "vi_VN": "Ánh xạ UPnP thất bại; hãy nhập IP công khai thủ công (hoặc chuyển tiếp cổng / dùng relay)"},
	# 网络自检
	"coop_net_check": {"zh_CN": "网络自检", "en": "Network check", "pt": "Verificação de rede", "vi_VN": "Kiểm tra mạng"},
	"coop_net_check_hint": {"zh_CN": "点击「网络自检」查看结果", "en": "Click \"Network check\" for results", "pt": "Clique em \"Verificação de rede\" para ver o resultado", "vi_VN": "Nhấn \"Kiểm tra mạng\" để xem kết quả"},
	"coop_netcheck_not_hosting": {"zh_CN": "未开房（端口未监听）", "en": "Not hosting (port not listening)", "pt": "Não está hospedando (porta não escutando)", "vi_VN": "Chưa tạo phòng (cổng chưa mở)"},
	"coop_netcheck_listening": {"zh_CN": "本机已在 UDP %d 监听", "en": "Local UDP %d is listening", "pt": "UDP %d local está escutando", "vi_VN": "UDP %d cục bộ đang lắng nghe"},
	"coop_netcheck_virtual": {"zh_CN": "检测到疑似代理/加速器网卡：%s", "en": "Possible proxy/accelerator adapter: %s", "pt": "Adaptador de proxy/acelerador detectado: %s", "vi_VN": "Phát hiện card mạng proxy/tăng tốc: %s"},
	"coop_netcheck_cgnat": {"zh_CN": "处于 CGNAT / 多 NAT：端口转发无效", "en": "Behind CGNAT / multi-NAT: port forwarding won't work", "pt": "Atrás de CGNAT / multi-NAT: encaminhamento não funciona", "vi_VN": "Sau CGNAT / nhiều NAT: chuyển tiếp cổng vô hiệu"},
	"coop_netcheck_router_public": {"zh_CN": "路由器公网：%s", "en": "Router public IP: %s", "pt": "IP público do roteador: %s", "vi_VN": "IP công khai của router: %s"},
	"coop_netcheck_exit_ip": {"zh_CN": "出口公网：%s", "en": "Egress public IP: %s", "pt": "IP público de saída: %s", "vi_VN": "IP công khai đầu ra: %s"},
	"coop_netcheck_no_ip": {"zh_CN": "无法获取公网 IP（可能无外网或被拦截）", "en": "Cannot get public IP (offline or blocked)", "pt": "Não foi possível obter IP público (offline ou bloqueado)", "vi_VN": "Không lấy được IP công khai (mất mạng hoặc bị chặn)"},
	"coop_netcheck_proxy": {"zh_CN": "疑似代理/CGNAT：远程直连通常不可用，建议用中继", "en": "Likely proxy/CGNAT: direct connect usually fails; use relay", "pt": "Provável proxy/CGNAT: conexão direta geralmente falha; use relay", "vi_VN": "Có thể do proxy/CGNAT: kết nối trực tiếp thường lỗi; hãy dùng relay"},
	"coop_netcheck_need_forward": {"zh_CN": "请确认路由器已转发 UDP %d 且防火墙放行；本机无法验证外网可达", "en": "Ensure the router forwards UDP %d and firewall allows it; external reachability cannot be verified locally", "pt": "Confirme que o roteador encaminha UDP %d e o firewall permite; não dá para verificar de fora localmente", "vi_VN": "Hãy đảm bảo router chuyển tiếp UDP %d và tường lửa cho phép; không thể xác minh từ ngoài tại máy"},
	"coop_lan_note": {"zh_CN": "同一局域网内可直接连接；房主在「选项」开启 UPnP 后，客机填公网 IP:端口即可跨网直连。", "en": "Connect directly within the same LAN; if the host enables UPnP in OPTION, clients can connect over the internet with the public IP:port.", "pt": "Conecte-se na mesma LAN; se o host ativar UPnP em OPÇÕES, clientes podem conectar pela internet com IP:porta público.", "vi_VN": "Kết nối trực tiếp trong cùng LAN; nếu chủ phòng bật UPnP trong TÙY CHỌN, người khác có thể kết nối qua internet bằng IP:cổng công khai."},
	# LAN 房间发现
	"coop_lan_scanning": {"zh_CN": "正在扫描局域网…", "en": "Scanning LAN...", "pt": "Procurando na LAN...", "vi_VN": "Đang quét LAN..."},
	"coop_lan_scanning_base": {"zh_CN": "正在扫描局域网", "en": "Scanning LAN", "pt": "Procurando na LAN", "vi_VN": "Đang quét LAN"},
	"coop_lan_rooms": {"zh_CN": "局域网房间", "en": "LAN rooms", "pt": "Salas LAN", "vi_VN": "Phòng LAN"},
	"coop_lan_no_rooms": {"zh_CN": "未发现房间", "en": "No rooms found", "pt": "Nenhuma sala encontrada", "vi_VN": "Không tìm thấy phòng"},
	# 版本/协议握手
	"coop_version_mismatch": {"zh_CN": "版本不一致，无法联机", "en": "Version mismatch, cannot join", "pt": "Versão incompatível", "vi_VN": "Phiên bản không khớp"},
	"coop_session_started": {"zh_CN": "本局已开始选人，请等待下一局后加入", "en": "Selection has started. Please join the next game.", "pt": "A seleção começou. Entre na próxima partida.", "vi_VN": "Đã bắt đầu chọn nhân vật. Hãy tham gia ván tiếp theo."},
	"coop_status_host_version_old": {"zh_CN": "房主版本过旧，请让对方更新联机 mod", "en": "Host version is outdated; ask them to update the coop mod", "pt": "Versão do host desatualizada; peça para atualizar", "vi_VN": "Chủ phòng cũ; hãy nhờ họ cập nhật mod"},
	"coop_status_handshake_timeout": {"zh_CN": "联机握手超时，可能版本不匹配", "en": "Handshake timed out (possible version mismatch)", "pt": "Tempo de handshake esgotado (versão incompatível?)", "vi_VN": "Quá hạn bắt tay (có thể lệch phiên bản)"},
	# 实时战绩面板
	"coop_sb_title": {"zh_CN": "战绩", "en": "SCOREBOARD", "pt": "PLACAR", "vi_VN": "BẢNG ĐIỂM"},
	"coop_sb_player": {"zh_CN": "玩家", "en": "Player", "pt": "Jogador", "vi_VN": "Người chơi"},
	"coop_sb_kills": {"zh_CN": "击杀", "en": "Kills", "pt": "Abates", "vi_VN": "Hạ gục"},
	"coop_sb_damage": {"zh_CN": "伤害", "en": "Damage", "pt": "Dano", "vi_VN": "Sát thương"},
	"coop_sb_coins": {"zh_CN": "金币", "en": "Coins", "pt": "Moedas", "vi_VN": "Xu"},
	# OPTION 页：调试窗口
	"coop_option_debug_hud": {"zh_CN": "调试窗口", "en": "Debug HUD", "pt": "HUD de depuração", "vi_VN": "Bảng gỡ lỗi"},
	"coop_option_upnp": {"zh_CN": "UPnP 自动端口映射", "en": "UPnP auto port mapping", "pt": "Mapeamento UPnP automático", "vi_VN": "Ánh xạ cổng UPnP tự động"},
	"coop_on": {"zh_CN": "开", "en": "ON", "pt": "LIG", "vi_VN": "BẬT"},
	"coop_off": {"zh_CN": "关", "en": "OFF", "pt": "DES", "vi_VN": "TẮT"},
	"coop_relay_server_placeholder": {"zh_CN": "域名或 IP[:端口]", "en": "Domain or IP[:port]", "pt": "Domínio ou IP[:porta]", "vi_VN": "Tên miền hoặc IP[:cổng]"},
	"coop_create_room": {"zh_CN": "创建房间", "en": "CREATE ROOM", "pt": "CRIAR SALA", "vi_VN": "TẠO PHÒNG"},
	"coop_room_code_empty": {"zh_CN": "房间号：-", "en": "Room: -", "pt": "Sala: -", "vi_VN": "Phòng: -"},
	"coop_room_code_creating": {"zh_CN": "正在创建房间…", "en": "Creating room...", "pt": "Criando sala...", "vi_VN": "Đang tạo phòng..."},
	"coop_room_code_value": {"zh_CN": "房间号：%s", "en": "Room: %s", "pt": "Sala: %s", "vi_VN": "Phòng: %s"},
	"coop_room_code_placeholder": {"zh_CN": "房间号", "en": "Room code", "pt": "Código da sala", "vi_VN": "Mã phòng"},
	"coop_join_room": {"zh_CN": "加入房间", "en": "JOIN ROOM", "pt": "ENTRAR NA SALA", "vi_VN": "VÀO PHÒNG"},
	"coop_relay_note": {"zh_CN": "自建中继；域名自动查 SRV，端口优先。", "en": "Self-hosted relay; bare domain uses SRV, explicit port first.", "pt": "Relay próprio; domínio usa SRV, porta explícita primeiro.", "vi_VN": "Relay tự dựng; tên miền dùng SRV, cổng ưu tiên trước."},
	# 已保存的中继服务器列表
	"coop_saved_servers": {"zh_CN": "已保存的服务器", "en": "Saved servers", "pt": "Servidores salvos", "vi_VN": "Máy chủ đã lưu"},
	"coop_server_list": {"zh_CN": "服务器列表", "en": "Server list", "pt": "Lista de servidores", "vi_VN": "Danh sách máy chủ"},
	"coop_server_close": {"zh_CN": "关闭", "en": "Close", "pt": "Fechar", "vi_VN": "Đóng"},
	"coop_server_name_placeholder": {"zh_CN": "名称", "en": "Name", "pt": "Nome", "vi_VN": "Tên"},
	"coop_server_save": {"zh_CN": "保存", "en": "SAVE", "pt": "SALVAR", "vi_VN": "LƯU"},
	"coop_server_delete": {"zh_CN": "删除", "en": "Delete", "pt": "Excluir", "vi_VN": "Xóa"},
	"coop_server_delete_confirm": {"zh_CN": "删除服务器「%s」？", "en": "Delete server \"%s\"?", "pt": "Excluir servidor \"%s\"?", "vi_VN": "Xóa máy chủ \"%s\"?"},
	"coop_saved_empty": {"zh_CN": "暂无保存的服务器", "en": "No saved servers", "pt": "Nenhum servidor salvo", "vi_VN": "Chưa có máy chủ đã lưu"},
	"coop_server_saved": {"zh_CN": "服务器已保存", "en": "Server saved", "pt": "Servidor salvo", "vi_VN": "Đã lưu máy chủ"},
	"coop_server_removed": {"zh_CN": "服务器已删除", "en": "Server deleted", "pt": "Servidor excluído", "vi_VN": "Đã xóa máy chủ"},
	"coop_server_invalid": {"zh_CN": "服务器地址无效", "en": "Invalid server address", "pt": "Endereço de servidor inválido", "vi_VN": "Địa chỉ máy chủ không hợp lệ"},
	"coop_cancel": {"zh_CN": "取消", "en": "Cancel", "pt": "Cancelar", "vi_VN": "Hủy"},
	"coop_dedicated_note": {"zh_CN": "专用服务器模式暂不可用。", "en": "Dedicated server mode is not available.", "pt": "Modo servidor dedicado indisponível.", "vi_VN": "Chế độ máy chủ riêng không khả dụng."},
	"coop_start_run": {"zh_CN": "开始游戏", "en": "START RUN", "pt": "INICIAR", "vi_VN": "BẮT ĐẦU"},
	"coop_test_room": {"zh_CN": "测试房", "en": "TEST ROOM", "pt": "SALA DE TESTE", "vi_VN": "PHÒNG TEST"},
	"coop_return_hint": {"zh_CN": "返回", "en": "Return", "pt": "Voltar", "vi_VN": "Quay lại"},
	"coop_unavailable": {"zh_CN": "不可用", "en": "unavailable", "pt": "indisponível", "vi_VN": "không khả dụng"},
	"coop_your_ip_format": {"zh_CN": "你的 IP：%s", "en": "Your IP: %s", "pt": "Seu IP: %s", "vi_VN": "IP của bạn: %s"},
	"coop_public_ip_format": {"zh_CN": "公网：%s", "en": "Public: %s", "pt": "Público: %s", "vi_VN": "Công khai: %s"},
	"coop_status_format": {"zh_CN": "%s · %s", "en": "%s · %s", "pt": "%s · %s", "vi_VN": "%s · %s"},
	"coop_status_offline": {"zh_CN": "离线", "en": "offline", "pt": "offline", "vi_VN": "ngoại tuyến"},
	"coop_status_relay_not_implemented": {"zh_CN": "中继联机尚未实现", "en": "relay networking is not implemented yet", "pt": "rede relay ainda não implementada", "vi_VN": "mạng relay chưa được triển khai"},
	"coop_status_dedicated_unavailable": {"zh_CN": "专用服务器模式不可用", "en": "dedicated server mode is not available", "pt": "modo servidor dedicado indisponível", "vi_VN": "chế độ máy chủ riêng không khả dụng"},
	"coop_status_host_failed": {"zh_CN": "开服失败", "en": "Host failed", "pt": "Falha ao hospedar", "vi_VN": "Tạo phòng thất bại"},
	"coop_status_join_failed": {"zh_CN": "加入失败", "en": "Join failed", "pt": "Falha ao entrar", "vi_VN": "Tham gia thất bại"},
	"coop_status_enter_host_ip": {"zh_CN": "加入失败：请输入主机局域网 IP", "en": "Join failed: enter host LAN IP", "pt": "Falha: informe o IP da LAN do host", "vi_VN": "Thất bại: nhập IP LAN của chủ phòng"},
	"coop_status_invalid_host_ip": {"zh_CN": "加入失败：请用主机局域网 IP，而非 0.0.0.0", "en": "Join failed: use host LAN IP, not 0.0.0.0", "pt": "Falha: use o IP da LAN, não 0.0.0.0", "vi_VN": "Thất bại: dùng IP LAN, không phải 0.0.0.0"},
	"coop_status_relay_failed": {"zh_CN": "中继失败", "en": "Relay failed", "pt": "Falha no relay", "vi_VN": "Relay thất bại"},
	"coop_status_relay_room_code_empty": {"zh_CN": "中继失败：房间号为空", "en": "Relay failed: room code is empty", "pt": "Relay falhou: código da sala vazio", "vi_VN": "Relay thất bại: mã phòng trống"},
	"coop_status_creating_relay_room": {"zh_CN": "正在创建中继房间", "en": "Creating relay room", "pt": "Criando sala relay", "vi_VN": "Đang tạo phòng relay"},
	"coop_status_only_host_start": {"zh_CN": "只有主机能开始联机", "en": "Only host can start a LAN run", "pt": "Só o host pode iniciar", "vi_VN": "Chỉ chủ phòng mới bắt đầu"},
	"coop_status_waiting_for_players": {"zh_CN": "等待所有玩家选择", "en": "Waiting for all players to select", "pt": "Aguardando todos escolherem", "vi_VN": "Đang chờ mọi người chọn"},
	"coop_status_connected_relay": {"zh_CN": "已连接中继", "en": "Connected to relay", "pt": "Conectado ao relay", "vi_VN": "Đã kết nối relay"},
	"coop_status_connected_host": {"zh_CN": "已连接主机", "en": "Connected to host", "pt": "Conectado ao host", "vi_VN": "Đã kết nối chủ phòng"},
	"coop_status_relay_connection_failed": {"zh_CN": "中继连接失败", "en": "Relay connection failed", "pt": "Falha na conexão do relay", "vi_VN": "Kết nối relay thất bại"},
	"coop_status_connection_failed": {"zh_CN": "连接失败", "en": "Connection failed", "pt": "Falha na conexão", "vi_VN": "Kết nối thất bại"},
	"coop_status_relay_disconnected": {"zh_CN": "中继已断开", "en": "Relay disconnected", "pt": "Relay desconectado", "vi_VN": "Relay đã ngắt"},
	"coop_status_server_disconnected": {"zh_CN": "与主机断开", "en": "Server disconnected", "pt": "Servidor desconectado", "vi_VN": "Máy chủ đã ngắt"},
	# 房主离开（LAN/Relay）：客户端提示后过场回主菜单
	"coop_host_left": {"zh_CN": "房主已离开，房间已关闭", "en": "Host left. Room closed.", "pt": "O anfitrião saiu. Sala fechada.", "vi_VN": "Chủ phòng đã rời. Phòng đã đóng."},
	# 断线重连
	"coop_reconnecting": {"zh_CN": "连接中断，正在重连", "en": "Connection lost, reconnecting", "pt": "Conexão perdida, reconectando", "vi_VN": "Mất kết nối, đang kết nối lại"},
	"coop_status_reconnected": {"zh_CN": "已重连", "en": "Reconnected", "pt": "Reconectado", "vi_VN": "Đã kết nối lại"},
	"coop_peer_offline": {"zh_CN": "掉线中", "en": "OFFLINE", "pt": "OFFLINE", "vi_VN": "MẤT KẾT NỐI"},
	"coop_status_relay_room_created": {"zh_CN": "中继房间 %s 已创建", "en": "Relay room %s created", "pt": "Sala relay %s criada", "vi_VN": "Đã tạo phòng relay %s"},
	"coop_status_selected_players": {"zh_CN": "已选择 %s 名玩家", "en": "Selected %s players", "pt": "%s jogadores selecionados", "vi_VN": "Đã chọn %s người chơi"},
	"coop_status_peer_joined": {"zh_CN": "玩家 %s 已加入", "en": "Peer %s joined", "pt": "Par %s entrou", "vi_VN": "Người %s đã vào"},
	"coop_status_peer_left": {"zh_CN": "玩家 %s 已离开", "en": "Peer %s left", "pt": "Par %s saiu", "vi_VN": "Người %s đã rời"},
	"coop_status_host_failed_detail": {"zh_CN": "开服失败：%s", "en": "Host failed: %s", "pt": "Falha ao hospedar: %s", "vi_VN": "Tạo phòng thất bại: %s"},
	"coop_status_join_failed_detail": {"zh_CN": "加入失败：%s", "en": "Join failed: %s", "pt": "Falha ao entrar: %s", "vi_VN": "Tham gia thất bại: %s"},
	"coop_status_hosting_lan_port": {"zh_CN": "局域网开服端口 %s", "en": "Hosting LAN on port %s", "pt": "Hospedando LAN na porta %s", "vi_VN": "Tạo LAN cổng %s"},
	"coop_status_hosting_address": {"zh_CN": "开服 %s", "en": "Hosting %s", "pt": "Hospedando %s", "vi_VN": "Tạo phòng %s"},
	"coop_status_upnp_unavailable": {"zh_CN": "UPnP 不可用，请手动端口转发或改用中继", "en": "UPnP unavailable; forward the port manually or use relay", "pt": "UPnP indisponível; encaminhe a porta ou use relay", "vi_VN": "UPnP không khả dụng; hãy chuyển tiếp cổng hoặc dùng relay"},
	"coop_status_joining_relay_room": {"zh_CN": "正在加入中继房间 %s", "en": "Joining relay room %s", "pt": "Entrando na sala relay %s", "vi_VN": "Đang vào phòng relay %s"},
	"coop_status_joining_address": {"zh_CN": "正在加入 %s", "en": "Joining %s", "pt": "Entrando em %s", "vi_VN": "Đang vào %s"},
	"coop_status_joined_relay_peer": {"zh_CN": "已作为 %s 加入中继", "en": "Joined relay as peer %s", "pt": "Entrou no relay como par %s", "vi_VN": "Đã vào relay với mã %s"},
	"coop_status_relay_failed_detail": {"zh_CN": "中继失败：%s", "en": "Relay failed: %s", "pt": "Falha no relay: %s", "vi_VN": "Relay thất bại: %s"},
	# 倒地/救援（本体 player.gd 引用）
	"lan_player_down": {"zh_CN": "倒地！", "en": "DOWN!", "pt": "CAÍDO!", "vi_VN": "GỤC!"},
	"lan_player_revived": {"zh_CN": "复起！", "en": "REVIVED!", "pt": "REVIVIDO!", "vi_VN": "HỒI SINH!"},
	"lan_rescue_prompt": {"zh_CN": "救援", "en": "RESCUE", "pt": "RESGATAR", "vi_VN": "CỨU"},
	# 倒地队友头顶求助（四语一致，保持需求字样）
	"coop_help": {"zh_CN": "HELP!", "en": "HELP!", "pt": "HELP!", "vi_VN": "HELP!"},
	# 选项页：其它联机玩家攻击反馈频率
	"coop_mode_option": {"zh_CN": "选项", "en": "OPTION", "pt": "OPÇÕES", "vi_VN": "TÙY CHỌN"},
	"coop_mode_subtitle_option": {"zh_CN": "其它联机玩家攻击反馈频率", "en": "Other players' attack feedback frequency", "pt": "Frequência de feedback dos outros jogadores", "vi_VN": "Tần suất phản hồi đòn của người khác"},
	"coop_section_connection": {"zh_CN": "连接", "en": "Connection", "pt": "Conexão", "vi_VN": "Kết nối"},
	"coop_section_remote": {"zh_CN": "其他玩家", "en": "Other players", "pt": "Outros jogadores", "vi_VN": "Người chơi khác"},
	"coop_section_display": {"zh_CN": "显示与网络", "en": "Display & Network", "pt": "Exibição e rede", "vi_VN": "Hiển thị và mạng"},
	"coop_option_remote_effect": {"zh_CN": "其它玩家特效", "en": "Others' effects", "pt": "Efeitos dos outros", "vi_VN": "Hiệu ứng người khác"},
	"coop_option_remote_flash": {"zh_CN": "其它玩家闪白", "en": "Others' hit flash", "pt": "Flash dos outros", "vi_VN": "Chớp trắng người khác"},
	"coop_option_remote_text": {"zh_CN": "其它玩家飘字", "en": "Others' damage text", "pt": "Texto de dano dos outros", "vi_VN": "Số sát thương người khác"},
	"coop_option_note": {"zh_CN": "仅影响其它联机玩家造成的特效/闪白/飘字；本地玩家与敌人不受影响。", "en": "Only other players' effects / hit flash / damage text. Local player and enemies are unaffected.", "pt": "Só efeitos/flash/texto de outros jogadores.", "vi_VN": "Chỉ ảnh hưởng hiệu ứng của người chơi khác."},
	# 选项页：玩家 ID
	"coop_option_player_id": {"zh_CN": "玩家 ID", "en": "Player ID", "pt": "ID do jogador", "vi_VN": "ID người chơi"},
	"coop_option_player_id_placeholder": {"zh_CN": "输入你的名字", "en": "Enter your name", "pt": "Digite seu nome", "vi_VN": "Nhập tên của bạn"},
	"coop_player_id_saved": {"zh_CN": "已保存", "en": "Saved", "pt": "Salvo", "vi_VN": "Đã lưu"},
	"coop_player_id_too_long": {"zh_CN": "不可输入超过12字符", "en": "Cannot exceed 12 characters", "pt": "Não pode exceder 12 caracteres", "vi_VN": "Không được vượt quá 12 ký tự"},
	# 准备房 / 选人 / 就绪 / 难度
	"coop_start_game": {"zh_CN": "开始游戏", "en": "START GAME", "pt": "INICIAR JOGO", "vi_VN": "BẮT ĐẦU GAME"},
	"coop_only_host_interact": {"zh_CN": "只有房主能够互动", "en": "Only the host can interact", "pt": "Só o anfitrião pode interagir", "vi_VN": "Chỉ chủ phòng mới tương tác được"},
	"coop_ready": {"zh_CN": "已就绪", "en": "READY", "pt": "PRONTO", "vi_VN": "SẴN SÀNG"},
	"coop_waiting_host": {"zh_CN": "等待房主选择", "en": "Waiting for host", "pt": "Aguardando o anfitrião", "vi_VN": "Đang chờ chủ phòng"},
	"coop_wait_all_ready": {"zh_CN": "等待所有人就绪", "en": "Waiting for all players", "pt": "Aguardando todos os jogadores", "vi_VN": "Đang chờ mọi người sẵn sàng"},
	"coop_wait_reconnect": {"zh_CN": "等待 %s 重新连接…", "en": "Waiting for %s to reconnect...", "pt": "Aguardando %s reconectar...", "vi_VN": "Đang chờ %s kết nối lại..."},
	"coop_room_number": {"zh_CN": "房间号", "en": "Room", "pt": "Sala", "vi_VN": "Phòng"},
	"coop_room_ip": {"zh_CN": "IP", "en": "IP", "pt": "IP", "vi_VN": "IP"},
	"coop_select_support": {"zh_CN": "支援角色选择", "en": "Support selection", "pt": "Seleção de apoio", "vi_VN": "Chọn nhân vật hỗ trợ"},
	"coop_support_empty": {"zh_CN": "空", "en": "None", "pt": "Nenhum", "vi_VN": "Không"},
	"coop_difficulty": {"zh_CN": "难度选择", "en": "Difficulty", "pt": "Dificuldade", "vi_VN": "Độ khó"},
	"coop_cancel_ready_hint": {"zh_CN": "按 ESC 取消就绪", "en": "Press ESC to cancel ready", "pt": "Pressione ESC para cancelar", "vi_VN": "Nhấn ESC để hủy sẵn sàng"},
	"coop_select_character_hint": {"zh_CN": "选择角色以确认", "en": "Pick a character to confirm", "pt": "Escolha um personagem", "vi_VN": "Chọn nhân vật để xác nhận"},
	# 大厅准备（开始球）
	"coop_prepared": {"zh_CN": "已准备", "en": "READY", "pt": "PRONTO", "vi_VN": "SẴN SÀNG"},
	"coop_players_not_ready": {"zh_CN": "需要所有玩家准备", "en": "All players must be ready", "pt": "Todos precisam estar prontos", "vi_VN": "Cần tất cả người chơi sẵn sàng"},
	# 聊天室
	"coop_chat_title": {"zh_CN": "聊天", "en": "CHAT", "pt": "BATE-PAPO", "vi_VN": "TRÒ CHUYỆN"},
	"coop_chat_placeholder": {"zh_CN": "输入消息…", "en": "Type a message...", "pt": "Digite uma mensagem...", "vi_VN": "Nhập tin nhắn..."},
	# MOD 面板描述（以中文原句为键；pt/vi 未给，install() 自动回落 en）
	"由荻某人的ETN联机版移植，SH移植并添加部分内容。": {"zh_CN": "由荻某人的ETN联机版移植，SH移植并添加部分内容。", "en": "Ported from 荻某人's ETN co-op version; ported and partially extended by SH."},
	# mod 构建/版本不一致警告（同版本号不同构建很常见：改过内容重打包）
	# 加入时的 mod 不一致弹窗（进入 / 退出）
	# 选人保险弹窗
	"coop_relay_outdated": {"zh_CN": "服务端要求更新 mod 后才能联机", "en": "Server requires a newer mod version", "pt": "O servidor exige uma versão mais nova do mod", "vi_VN": "Máy chủ yêu cầu phiên bản mod mới hơn"},
	"coop_selected_character": {"zh_CN": "已选择：%s", "en": "Selected: %s", "pt": "Selecionado: %s", "vi_VN": "Đã chọn: %s"},
	"coop_selection_mismatch_title": {"zh_CN": "角色选择不一致", "en": "Character mismatch", "pt": "Personagem diferente", "vi_VN": "Nhân vật không khớp"},
	"coop_selection_mismatch_body": {"zh_CN": "主机记录的角色：%s\n你选择的角色：%s", "en": "Host recorded: %s\nYour choice: %s", "pt": "Registrado no host: %s\nSua escolha: %s", "vi_VN": "Chủ phòng ghi nhận: %s\nBạn chọn: %s"},
	"coop_selection_resend": {"zh_CN": "以我的选择重新上报", "en": "Report my choice", "pt": "Enviar minha escolha", "vi_VN": "Gửi lựa chọn của tôi"},
	"coop_selection_follow": {"zh_CN": "跟随主机记录", "en": "Follow host", "pt": "Seguir o host", "vi_VN": "Theo chủ phòng"},	"coop_join_warn_title": {"zh_CN": "mod 不一致", "en": "Mod mismatch", "pt": "Mod diferente", "vi_VN": "Mod không khớp"},
	"coop_join_warn_intro": {"zh_CN": "与主机的 mod 不一致，继续联机可能出现异常：", "en": "Your mods differ from the host; issues may occur:", "pt": "Seus mods diferem do host; podem ocorrer problemas:", "vi_VN": "Mod của bạn khác chủ phòng; có thể gặp lỗi:"},
	"coop_join_warn_build": {"zh_CN": "联机 mod 构建不一致（主机 %s / 你 %s）", "en": "Co-op mod build mismatch (host %s / you %s)", "pt": "Build do mod co-op diferente (host %s / você %s)", "vi_VN": "Bản dựng mod co-op khác (chủ phòng %s / bạn %s)"},
	"coop_join_warn_mods": {"zh_CN": "mod 列表不一致：%s", "en": "Mod list mismatch: %s", "pt": "Lista de mods diferente: %s", "vi_VN": "Danh sách mod khác: %s"},
	"coop_join_enter": {"zh_CN": "进入", "en": "Enter", "pt": "Entrar", "vi_VN": "Vào"},
	"coop_join_exit": {"zh_CN": "退出", "en": "Leave", "pt": "Sair", "vi_VN": "Thoát"},	"coop_mod_build_mismatch": {"zh_CN": "你的 mod 与主机构建不一致（主机 %s / 你 %s），可能出现异常，建议使用同一安装包", "en": "Your mod build differs from the host (%s / you %s). Issues may occur; use the same package.", "pt": "Seu mod é diferente do host (%s / você %s). Pode haver problemas; use o mesmo pacote.", "vi_VN": "Mod của bạn khác chủ phòng (%s / bạn %s). Có thể gặp lỗi; hãy dùng cùng gói."},
	"coop_mod_build_mismatch_host": {"zh_CN": "玩家 %s 的 mod 构建与主机不一致", "en": "Player %s has a different mod build than the host", "pt": "O jogador %s tem um mod diferente do host", "vi_VN": "Người chơi %s có mod khác chủ phòng"},
	"coop_version_mismatch_detail": {"zh_CN": "mod 版本不一致（主机 %s / 你 %s），请更新到同一版本", "en": "Mod version mismatch (host %s / you %s). Update to the same version.", "pt": "Versão do mod diferente (host %s / você %s). Atualize para a mesma versão.", "vi_VN": "Phiên bản mod không khớp (chủ phòng %s / bạn %s). Hãy cập nhật cùng phiên bản."},
}


static var _installed: bool = false


static func install() -> void:
	if _installed:
		return
	_installed = true
	for loc in LOCALES:
		var t := Translation.new()
		t.locale = loc
		for key in MESSAGES.keys():
			var entry: Dictionary = MESSAGES[key]
			var text: String = str(entry.get(loc, entry.get("en", "")))
			t.add_message(StringName(key), StringName(text))
		# 经 ModAPI 注册（ModManager 记账，便于统一管理与后续回收）；异常情况下退回直接注册
		if not ModAPI.register_translation(t):
			TranslationServer.add_translation(t)
