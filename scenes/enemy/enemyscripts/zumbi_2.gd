extends Zumbi

@export var AttackPlayer: AnimationPlayer

@export var is_attacking: bool = false

@export var attackHitbox: CollisionShape2D



func _physics_process(delta: float) -> void:
	super(delta)

func enemy_behaviour(_delta):
	if !is_attacking:
		super(_delta)
	elif !is_on_floor():
		velocity.y = GRAVITY


func _on_detection_area_area_entered(area: Area2D) -> void:
	if area.is_in_group("playerHurtbox"):
		is_attacking = true
		velocity.x = 0
		AttackPlayer.play.call_deferred("fowardAttack")


func _on_attack_hitbox_area_entered(area: Area2D) -> void:
	if area.is_in_group("playerHurtbox"):
		PlayerStats.playerHealth -= 1
		
