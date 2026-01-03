extends CharacterBody2D


var direction = Vector2(0, 0)
var ball_to_follow: CharacterBody2D;

var AI_DELAY = 0.15
var timer: float

# Called when the node enters the scene tree for the first time.
func _ready():
	ball_to_follow = get_tree().get_first_node_in_group("balls")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if not ball_to_follow or not ball_to_follow.is_moving:
		return; 
		
	var y_range = [ball_to_follow.position.y + 20, ball_to_follow.position.y - 20]
	if position.y < y_range[0] and position.y > y_range[1]:
		direction = Vector2(0, 0)
	
	timer += delta
	if timer > AI_DELAY:
		timer = 0;
		if position.y > y_range[0]:
			direction = Vector2(0, -1)
		elif position.y < y_range[1]:
			direction = Vector2(0, 1)
			
	move_and_collide(direction * Global.SPEED * delta)
