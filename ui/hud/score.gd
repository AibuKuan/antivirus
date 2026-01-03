extends Control

var score = 100

func decrease():
	score -= 10
	$HBoxContainer/Label.text = str(score)
	_update_color()
	
func increase():
	score += 10
	$HBoxContainer/Label.text = str(score)
	_update_color()
	
func reset():
	score = 100
	$HBoxContainer/Label.text = str(score)
	_update_color()
	
func _update_color():
	if score > 50:
		$HBoxContainer/Title.add_theme_color_override("font_color", Color.GREEN)
		$HBoxContainer/Label.add_theme_color_override("font_color", Color.GREEN)
		$HBoxContainer/Label2.add_theme_color_override("font_color", Color.GREEN)
	elif score > 0:
		$HBoxContainer/Title.add_theme_color_override("font_color", Color.YELLOW)
		$HBoxContainer/Label.add_theme_color_override("font_color", Color.YELLOW)
		$HBoxContainer/Label2.add_theme_color_override("font_color", Color.YELLOW)
	elif score > -50:
		$HBoxContainer/Title.add_theme_color_override("font_color", Color.RED)
		$HBoxContainer/Label.add_theme_color_override("font_color", Color.RED)
		$HBoxContainer/Label2.add_theme_color_override("font_color", Color.RED)
	else:
		$HBoxContainer/Title.add_theme_color_override("font_color", Color.BLACK)
		$HBoxContainer/Label.add_theme_color_override("font_color", Color.BLACK)
		$HBoxContainer/Label2.add_theme_color_override("font_color", Color.BLACK)
