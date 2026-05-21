extends CharacterBody2D
class_name Enemy

var KBForce : float = 600
var KBDecay: float = 2000
var timer := 0.2
var timeLeft: float = 0
@export var health = 50
@export var damage = 1

var is_knocked : bool = false

func _physics_process(delta: float) -> void:
	if is_knocked:
		handle_knockback(delta)
	else:
		enemy_behaviour(delta)
	if health <= 0:
		death()
		


func apply_knockback(source: Vector2, force := KBForce):
	var direction = (global_position - source).normalized()
	
	velocity = direction * force
	is_knocked = true
	timeLeft = timer

func handle_knockback(delta):
	timeLeft -= delta
	
	velocity.x = move_toward(velocity.x, 0, KBDecay * delta)
	velocity.y = move_toward(velocity.y, 0, KBDecay * delta)
	
	if timeLeft <= 0 and abs(velocity.x) < 10 and abs(velocity.y) < 10:
		is_knocked = false
	
	move_and_slide()

func enemy_behaviour(_delta):
	pass

func death():
	pass

func _on_hitbox_area_entered(_area: Area2D) -> void:
	pass
