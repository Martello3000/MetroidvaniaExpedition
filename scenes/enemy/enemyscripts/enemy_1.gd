extends Enemy
class_name Enemy1

@export var sprite: AnimatedSprite2D

@export var groundRight: RayCast2D
@export var groundLeft: RayCast2D
@export var wallLeft: RayCast2D
@export var wallRight: RayCast2D

var speed = 150
var gravity = 3000
var direction: bool = false
var has_target: bool = false


func _ready() -> void:
	KBDecay = 2000

func _process(_delta: float) -> void:
	if health <= 0:
		queue_free()

func _physics_process(_delta: float) -> void:
	super(_delta)
	move_and_slide()

func enemy_behaviour(_delta):
	if has_target:
		pass
	else:
		sprite.flip_h = direction
		
		if !groundRight.is_colliding() or wallRight.is_colliding():
			direction = !direction
		if !groundLeft.is_colliding() or wallLeft.is_colliding():
			direction = !direction
		
		if !is_on_floor():
			velocity.y += gravity * _delta
		
		if direction:
			velocity.x = 1 * speed
		elif !direction:
			velocity.x = -1 * speed


func _on_enemy_1_hurtbox_area_entered(area: Area2D) -> void:
	var parent_node = area.get_parent()
	if parent_node.name == "Player":
		PlayerStats.playerHealth -= 1
