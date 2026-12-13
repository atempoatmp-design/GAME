extends Area2D

@onready var SOUND = preload("res://sound_creator.tscn")
@export var TYPEass = 1


func _on_body_entered(body: main_son) -> void:
	var newsound = SOUND.instantiate()
	get_parent().add_child(newsound)
	body.ADDSON(TYPEass)
	body.ADDSON(TYPEass)
	queue_free()
