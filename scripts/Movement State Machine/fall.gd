extends State
class_name PlayerFall


@export var fall_velocity = 1800
@export var fall_gravity = 4000
@export var coyote: Timer

@export var animSprite: AnimatedSprite2D
@export var player: CharacterBody2D

func Enter():
	pass

func Update(_delta:float):
	handle_movement(_delta)
	if player.is_on_floor():
		state_transition.emit(self,"Idle")
		#Permite pular caso coyote timer ainda não tenha acabado
	elif Input.is_action_just_pressed("jump") and coyote.time_left > 0:
		state_transition.emit(self, "Jump")

func Exit():
	pass

#Falling movement
func handle_movement(_delta):
	var input_direction := signf(Input.get_axis("move_left","move_right"))

	player.velocity.x = input_direction * GlobalVariables.WALK_VELOCITY
	player.velocity.y = move_toward(player.velocity.y,fall_velocity, fall_gravity * _delta)
	player.move_and_slide()
