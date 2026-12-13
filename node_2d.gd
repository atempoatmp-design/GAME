extends Node2D

@onready var WAOS = preload("res://BOY.tscn")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _on_timer_timeout() -> void:
	if  randi_range(1 , 2) == 1:
		var newman = WAOS.instantiate()
		newman.global_scale = global_scale
		add_child(newman)
