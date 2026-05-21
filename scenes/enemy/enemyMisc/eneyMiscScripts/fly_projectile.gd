extends Area2D
class_name BasicProjectile

var shoot_speed: float = 500
var direction: Vector2 = Vector2.ZERO
var damage: int = 1

func _physics_process(delta: float) -> void:
	position += shoot_speed * direction * delta
	
	

func set_direction(dir: Vector2):
	direction = dir
	rotation = dir.angle()

func destroy():
	queue_free()

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	destroy()





func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("playerHurtbox"):
		queue_free()
