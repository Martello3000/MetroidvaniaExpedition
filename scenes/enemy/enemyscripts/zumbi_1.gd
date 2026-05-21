extends Enemy
class_name Zumbi

@export var WallRC: RayCast2D
@export var FloorRC: RayCast2D
@export var flip: Node2D

const GRAVITY = 400
@export var SPEED = 150
const JUMP_VELOCITY = -400.0
var direction: int = 1

func _ready() -> void:
	flip.scale.x = direction



func _physics_process(_delta: float) -> void:
	super(_delta)
	
	if health <= 0:
		death()

func enemy_behaviour(_delta):
	
	velocity.x = direction * SPEED
	
	if !is_on_floor():
		velocity.y = GRAVITY
	
	if WallRC.is_colliding() or (!FloorRC.is_colliding() and is_on_floor()):
		direction = -direction
		flip.scale.x = direction
	move_and_slide()

func death():
	queue_free()
