extends State
class_name PlayerJump

@export var jump_deceleration = 2000
@export var jump_velocity = -800

@export var animSprite: AnimatedSprite2D
@export var player: CharacterBody2D
@export var coyote: Timer

func Enter():
	player.velocity.y = jump_velocity
	coyote.stop()
	

func Update(_delta:float):
	handle_movement(_delta)
	if Input.is_action_just_released("jump") or player.velocity.y >= 0:
		player.velocity.y = 0
		state_transition.emit(self, "Fall")

func Exit():
	pass

#Walking movement
func handle_movement(_delta):
	var input_direction := signf(Input.get_axis("move_left","move_right"))
	#if input_direction:
	#	animSprite.flip_h = input_direction < 0
	player.velocity.x = input_direction * GlobalVariables.WALK_VELOCITY
	
	#movimento vertical
	player.velocity.y = move_toward(player.velocity.y, 0, jump_deceleration * _delta)
	
	player.move_and_slide()
