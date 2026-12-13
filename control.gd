extends Control

@export var NUMBEROFGUYS:int
@export var howmanyleft:int
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$Control/Label.text = str(NUMBEROFGUYS ) 
