extends State

@export var player: CharacterBody2D
@export var HurtboxCollision: CollisionShape2D

var knockbackForce := 1500
var knockbackVertical := -900
var knockbackDecay : float = 5000
var timer := 0.2
var timeLeft := 0.0

func Enter():
	GlobalVariables.can_move = false
	
	player.velocity.x = player.KBdirection.x * knockbackForce
	player.velocity.y = knockbackVertical
	
	timeLeft = timer


func Update(_delta:float):
	timeLeft -= _delta
	
	player.velocity.x = move_toward(player.velocity.x, 0, knockbackDecay * _delta)
	player.velocity.y = move_toward(player.velocity.y, 0, knockbackDecay * _delta)
	
	if timeLeft <= 0:
		state_transition.emit(self, "Fall")
	
	
	player.move_and_slide()


func Exit():
	GlobalVariables.can_move = true
