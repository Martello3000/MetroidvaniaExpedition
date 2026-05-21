extends Fly

const BULLET = preload("res://scenes/enemy/enemyMisc/fly_projectile.tscn")

@export var attackTimer: Timer

var attacking: bool = false




func _physics_process(_delta: float) -> void:
	if target:
		if global_position.distance_to(target.global_position) <= 600 and LOSresult.name == "Player":
			attacking = true
			
	super(_delta)

func enemy_behaviour(_delta):
	if !attacking:
		super(_delta)


func attack():
	var projectile = BULLET.instantiate()
	var direction = (target.global_position - global_position).normalized()
	projectile.set_direction(direction)
	add_child(projectile)
	if global_position.distance_to(target.global_position) >= 600 and LOSresult.name == "Player":
		attacking = false


func _on_attack_timer_timeout() -> void:
	if attacking:
		attack()

func _on_detection_area_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		attackTimer.start()
		super(body)
