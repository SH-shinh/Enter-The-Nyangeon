extends EquipItem


func _on_equip():
	player = get_tree().get_first_node_in_group("Player")
	PlayerData.player_ability_changed_end.connect(melee_damage_count)
	melee_damage_count()

func melee_damage_count():
	var current_player := player
	if current_player == null or current_player.get("stats") == null:
		return
	current_player.stats.kick_damage += current_player.stats.bullet_damage * 0.5
	PlayerData.emit_player_ability_changed()
