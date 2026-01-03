extends CharacterBody2D

var DEFAULT_SCALE = Vector2(1.3, 1.3)
var ROTATE_SPEED = 1
var SPEED = 1000
var rot_dir = "clockwise"
var is_moving = false;
var direction: Vector2 = Vector2.LEFT


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	# Rotate the ball
	if rot_dir == "clockwise":
		rotation -= ROTATE_SPEED * delta
	elif rot_dir == "counter-clockwise":
		rotation += ROTATE_SPEED * delta
	# rotation = fmod(rotation, 2 * PI)

	if not is_moving:
		return
		
	var collision = move_and_collide(direction * SPEED * delta)
	
	if collision:
		_handle_collision(collision)
		
		
func _handle_collision(collision: KinematicCollision2D):
	var collider = collision.get_collider()
	
	if collider.is_in_group("player") or collider.is_in_group("enemy"):
		var col_shape = collider.get_node("CollisionShape2D")
		var height = col_shape.shape.get_rect().size.y
		
		# Calculate hit position relative to paddle center (-0.5 to 0.5)
		var relative_y = (global_position.y - collider.global_position.y) / height
		var angle = relative_y * (PI / 3) # Limit to 60 degrees for better gameplay
		
		if collider.is_in_group("player"):
			direction = Vector2(cos(angle), sin(angle))
		else:
			direction = Vector2(-cos(angle), sin(angle))
			
		direction = direction.normalized()
	else:
		# Wall bounces
		direction = direction.bounce(collision.get_normal())
		
	if rot_dir == "clockwise":
		rot_dir = "counter-clockwise"
	elif rot_dir == "counter-clockwise":
		rot_dir = "clockwise"

	_hit_pop()

	$AudioStreamPlayer2D.stop()
	$AudioStreamPlayer2D.play()


func _hit_pop():
	var tween := create_tween()
	tween.set_trans(Tween.TRANS_BACK)
	tween.set_ease(Tween.EASE_OUT)

	tween.tween_property($Sprite2D, "scale", DEFAULT_SCALE * 1.3, 0.1)
	tween.tween_property($Sprite2D, "scale", DEFAULT_SCALE, 0.5)
