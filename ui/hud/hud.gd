extends CanvasLayer

signal pause_game_requested
signal resume_game_requested
signal reset_game_requested


func show_instruction():
	$Control/Instruction.show()
	$Control/Instruction2.show()
	

func hide_instruction():
	$Control/Instruction.hide()
	$Control/Instruction2.hide()


func increment_player_score():
	$Control/EnemyScore.decrease()


func increment_enemy_score():
	$Control/PlayerScore.decrease()
	

func _on_open_menu_pressed():
	pause_game_requested.emit()
	hide_instruction()
	$Control/Menu.show()


func _on_menu_resume_game_requested():
	resume_game_requested.emit()
	$Control/Menu.hide()


func _on_menu_reset_game_requested():
	reset_game_requested.emit()
