extends RigidBody2D
class_name SON
var dada = self.get_parent()
@export var POWER = 2
func _ready() -> void:
	dada = $".."
	$bla.play()
	$bla.pitch_scale = randf_range(0.5 , 1.5)
	global_position = global_position + Vector2(randf_range(-30 , 30)  , randf_range(-30 , 30) )
	top_level = true
const DISTANCE = 100
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	animation("STILL")
	if $RayCast2D.is_colliding() and $floor.is_colliding():
		apply_impulse(Vector2(0, -100))
	if  global_position.distance_to(dada.global_position) > DISTANCE :
		animation("walk")
		if dada.global_position < global_position:
			$AnimatedSprite2D.flip_h = true
			$RayCast2D.target_position.x= -60
			apply_force(Vector2(global_position.distance_to(dada.global_position) * -5  , 0))
		if dada.global_position > global_position:
			$RayCast2D.target_position.x = 60
			$AnimatedSprite2D.flip_h = false
			apply_force(Vector2(global_position.distance_to(dada.global_position) * 5  , 0))
	if Input.is_action_pressed("ui_down"):
		apply_impulse(Vector2(0, 50))


func animation(WHATONE):
	if WHATONE == "STILL" :
		$AnimatedSprite2D.play("STILL")
	if WHATONE == "walk" :
		$AnimatedSprite2D.play("walk")
	if WHATONE == "jump" :
		$AnimatedSprite2D.play("jump")

func destruc():
	get_parent().QUITSON()
	queue_free()
