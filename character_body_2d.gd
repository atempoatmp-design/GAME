extends CharacterBody2D
class_name main_son
@onready var MANKIND =  $Node2D
const SPEED = 811.0
const JUMP_VELOCITY = -400.0
var son = preload("res://son.tscn")
var son2 = preload("res://ANOTHERSON.tscn")
var HOWMANYSONS = 0
@export var WIN = 0
func _ready() -> void:
	set_physics_process(true)
	
func _physics_process(delta: float) -> void:
	$CanvasLayer/Control.howmanyleft = WIN
		# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	
	velocity.x = lerp(velocity.x , direction * SPEED , 0.1)
	if direction == 1:
		
		$AnimatedSprite2D.play("walk")
		$AnimatedSprite2D.flip_h = false
	elif  direction == -1:
		$AnimatedSprite2D.play("walk")
		$AnimatedSprite2D.flip_h = true
	else :
		$AnimatedSprite2D.play("STILL")
		
	# Add the gravity.
	if $"GUY FINDER".is_colliding():
		if Input.is_action_just_pressed("ui_down"):
			velocity.y = -JUMP_VELOCITY
		if Input.is_action_pressed("ui_accept"):
			$AnimatedSprite2D.play("UP")
			velocity.y = JUMP_VELOCITY / 1.5
	else:
		if not is_on_floor():
			$AnimatedSprite2D.play("jump")
			velocity += get_gravity() * delta

		# Handle jump.
		if Input.is_action_just_pressed("ui_accept") and is_on_floor():
			$AnimatedSprite2D.play("jump")
			velocity.y = JUMP_VELOCITY
	# Get the input direction and handle the movement/deceleration.

	move_and_slide()


func ADDSON(TYPE):
	HOWMANYSONS += 1
	$CanvasLayer/Control.NUMBEROFGUYS = HOWMANYSONS
	if TYPE == 1:
		var new_son = son.instantiate()
		new_son.global_position = global_position
		add_child(new_son)
	if TYPE == 2:
		var new_son = son2.instantiate()
		new_son.global_position = global_position
		add_child(new_son)
	
func QUITSON():
	HOWMANYSONS -= 1
	$CanvasLayer/Control.NUMBEROFGUYS = HOWMANYSONS







func _on_rapier_area_2d_body_entered(body: PiCKABLE) -> void:
	WIN += 1
	body.TAKEN(self ,MANKIND)


func _on_zss_body_entered(body: RAT) -> void:
	set_physics_process(false)
	$"CanvasLayer/morir1}".show()


func _on_morir_1_close_requested() -> void:
	get_tree().reload_current_scene()
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("r"):
		get_tree().reload_current_scene()
