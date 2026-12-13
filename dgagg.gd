extends CharacterBody2D
class_name RAT
@export var main:main_son
@export var LIFE = 6
var CANTAKe = false
# Called when the node enters the scene tree for the first time.
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:

	if CANTAKe == true:
		transform = lerp(transform , transform.looking_at(main.global_position) , 0.2)
		velocity = transform.x * global_position.distance_to(main.global_position)
		move_and_slide()
	else:
		if main.WIN > 1:
			SHOWSTOPPER()



func SHOWSTOPPER():
	CANTAKe = true
	global_position = main.global_position + Vector2(600 , 300)
