extends Zumbi

@export var AnimPlayer:AnimationPlayer

var is_attacking: bool = false
var locked_on: bool = false
var target: Area2D
var playerLOS

const jump_deceleration = 500

func _physics_process(delta: float) -> void:
	super(delta)


func enemy_behaviour(_delta):
	if is_attacking and is_on_floor():
		AnimPlayer.play("projectile")
		await AnimPlayer.animation_finished
		set_facing_direction()
		if playerLOS == false:
			is_attacking = false
		
	elif locked_on:
		
		set_facing_direction()
		
		velocity.x = direction * SPEED

		
		move_and_slide()
	elif !is_attacking:
		super(_delta)
	if !is_on_floor():
		velocity.y = GRAVITY

func _on_detection_area_area_entered(area: Area2D) -> void:
	if area.is_in_group("playerHurtbox"):
		playerLOS = true
		target = area
		locked_on = true
		if is_attacking == false:
			set_facing_direction()
		is_attacking = true

func jump(_delta):
	velocity.y = JUMP_VELOCITY
	velocity.y = move_toward(velocity.y, 0, jump_deceleration * _delta)


func _on_detection_area_area_exited(area: Area2D) -> void:
	if area.is_in_group("playerHurtbox"):
		playerLOS = false

func set_facing_direction():
	if target.global_position.x < global_position.x:
		direction = -1
	elif target.global_position.x > global_position.x:
		direction = 1
	flip.scale.x = direction
