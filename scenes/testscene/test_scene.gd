extends Node2D

@export var player: CharacterBody2D
@export var topRight: Marker2D
@export var bottomLeft: Marker2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	player.set_camera_limits(topRight.global_position, bottomLeft.global_position)
