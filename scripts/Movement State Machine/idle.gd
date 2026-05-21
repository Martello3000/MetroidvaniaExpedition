extends State
class_name PlayerIdle

@export var player: CharacterBody2D
@export var playeranim: AnimatedSprite2D

func Enter():
	playeranim.play("idle")
	
	#reseta cargas do gancho direcional
	PlayerStats.hookCharges = PlayerStats.maxHookCharges

func Update(_delta:float):
	if Input.get_axis("move_left","move_right") and player.is_on_floor():
		state_transition.emit(self, "Walk")
	if !player.is_on_floor():
		state_transition.emit(self,"Fall")
	if Input.is_action_just_pressed("jump"):
		state_transition.emit(self, "Jump")

func Exit():
	pass
