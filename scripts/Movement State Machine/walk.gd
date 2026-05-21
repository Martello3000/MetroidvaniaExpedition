extends State
class_name PlayerWalk


@export var coyote: Timer
@export var animSprite: AnimatedSprite2D
@export var player: CharacterBody2D
@export var Attacks: Node2D

func Enter():
	
	#reseta cargas do gancho direcional
	PlayerStats.hookCharges = PlayerStats.maxHookCharges

func Update(_delta:float):
	handle_movement()
	if !Input.get_axis("move_left","move_right"):
		state_transition.emit(self, "Idle")
	if !player.is_on_floor():
		#começa timer do coyote time
		coyote.start()
		state_transition.emit(self, "Fall")
	if player.is_on_floor() and Input.is_action_just_pressed("jump"):
		state_transition.emit(self, "Jump")

func Exit():
	pass

#Walking movement
func handle_movement():
	var input_direction := signf(Input.get_axis("move_left","move_right"))

	player.velocity.x = input_direction * GlobalVariables.WALK_VELOCITY
	player.move_and_slide()
