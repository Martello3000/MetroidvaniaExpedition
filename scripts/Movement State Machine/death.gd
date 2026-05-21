extends State

@export var player: CharacterBody2D
@export var playerHurtbox: CollisionShape2D
@export var CL: CanvasLayer

var timer

func Enter():
	playerHurtbox.disabled = true
	GlobalVariables.can_move = false
	PlayerStats.reset_stats()
	CL.visible = false
	player.visible = false
	timer = 1


func Update(_delta:float):
	timer -= _delta
	if timer <= 0 :
		if get_tree().current_scene.scene_file_path != GlobalVariables.lastCheckpointScene:
			print("changing scene")
			get_tree().change_scene_to_file(GlobalVariables.lastCheckpointScene)
		else:
			print("reloading scene")
			get_tree().reload_current_scene()
		GlobalVariables.reset_variables()
		print("setting player position")


func Exit():
	pass
