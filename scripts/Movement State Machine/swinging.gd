extends State

@export var hook: Sprite2D
@export var player: CharacterBody2D
@export var rope: Line2D

var radius = 300
var maxAngle: float = PI/2
var speed = 3
var time := 0.0
var targetPosition := Vector2.ZERO

var swinging := false


func Enter():
	GlobalVariables.can_move = false
	targetPosition = hook.global_position


func Update(delta:float):
	hook.global_position = targetPosition
	rope.set_point_position(1, hook.position)
	
	if !swinging:
		adjust_position(delta)
	else:
		swing(delta)
	
	if Input.is_action_just_pressed("jump"):
		state_transition.emit(self, "Jump")
	if Input.is_action_just_pressed("aim_down"):
		state_transition.emit(self, "Fall")


func Exit():
	GlobalVariables.can_move = true
	swinging = false
	hook.position = Vector2.ZERO
	rope.set_point_position(1,Vector2.ZERO)
	hook.visible = false

func swing(delta):
	time += delta * speed
	
	var angle = sin(time) * maxAngle + PI / 2
	
	var offset = Vector2(cos(angle), sin(angle)) * radius
	player.global_position = targetPosition + offset
	hook.global_position = targetPosition
	rope.set_point_position(1, hook.position)

func start_swing():
	var dir = (player.global_position - targetPosition).normalized()

	var angle = atan2(dir.y, dir.x)

	var swing_angle = wrapf(angle - PI/2, -PI, PI)

	swing_angle = clamp(swing_angle, -maxAngle, maxAngle)

	var normalized = clamp(swing_angle / maxAngle, -1.0, 1.0)
	time = asin(normalized)


	var going_down = swing_angle > 0 
	var derivative = cos(time)     

	if (going_down and derivative > 0) or (not going_down and derivative < 0):
		time = PI - time

func adjust_position(delta):
	var to_player = player.global_position - targetPosition
	var dir = to_player.normalized()

	var rawAngle = atan2(dir.y, dir.x) - PI/2

	var chosenAngle: float

	if rawAngle >= -maxAngle and rawAngle <= maxAngle:
		chosenAngle = rawAngle
	else:
		if to_player.x >= 0:
			chosenAngle = -maxAngle
		else:
			chosenAngle = maxAngle 

	var targetOffset = Vector2(
		cos(chosenAngle + PI/2),
		sin(chosenAngle + PI/2)
	) * radius

	var targetPos = targetPosition + targetOffset

	var t = 1.0 - exp(-delta * 20.0)
	player.global_position = player.global_position.lerp(targetPos, t)

	if player.global_position.distance_to(targetPos) < 2.0:
		start_swing()
		swinging = true
