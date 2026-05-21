extends Enemy1

@export var attacktimer: Timer

var attacking: bool = false
var attackSpeed = 1000

func _ready() -> void:
	KBDecay = 4000

func enemy_behaviour(_delta):
	if attacking:
		attacktimer.start()
		attack()
	if has_target and !attacking:
		attacking = true
	else:
		sprite.flip_h = !direction
		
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


func attack():
	if direction:
		velocity.x = 1 * 50000
	elif !direction:
		velocity.x = -1 * 50000


func _on_detection_area_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		if body.global_position < global_position:
			direction = false
		else:
			direction = true
		has_target = true

#wtf sei la

func _on_detection_area_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		has_target = false


func _on_attack_timer_timeout() -> void:
	attacking = false
