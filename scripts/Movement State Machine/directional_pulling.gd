extends State

const PULLVELOCITY = 40000

@export var rope: Line2D
@export var hook: Sprite2D
@export var hookCollision: CollisionShape2D
@export var player: CharacterBody2D
var hookedPosition
var collision

func Enter():
	hookedPosition = hook.global_position

func Update(_delta:float):
	PullPlayer(_delta)
	
	#muda de estado quando colide
	if collision:
		state_transition.emit(self, "DirectionalGrappled")
	
	if Input.is_action_pressed("jump"):
		GlobalVariables.can_move = true
		state_transition.emit(self, "Jump")
	
	if Input.is_action_pressed("aim_down"):
		GlobalVariables.can_move = true
		state_transition.emit(self, "Fall")

func Exit():
	hook.visible = false
	hook.position = Vector2(0,0)
	rope.set_point_position(1,rope.get_point_position(0))

func PullPlayer(delta):
	if player.global_position.distance_to(hook.global_position) > 5:
		var direction = player.global_position.direction_to(hook.global_position)
		player.velocity = direction * PULLVELOCITY * delta
		rope.set_point_position(1, hook.position)
		hook.global_position = hookedPosition
		collision = player.move_and_collide(player.velocity * delta)
	else:
		print("Aconteceu alguma bosta em DirectionalPulling")
