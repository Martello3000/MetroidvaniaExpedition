extends Enemy

@onready var player: CharacterBody2D = get_tree().get_first_node_in_group("player")

var speed = 200
var playerDetected: bool = false

func _ready() -> void:
	KBDecay = 2000

func _process(_delta: float) -> void:
	if health <= 0:
		queue_free()

func _physics_process(_delta: float) -> void:
	super(_delta)
	move_and_slide()

func enemy_behaviour(_delta):
	if player and playerDetected:
		velocity = global_position.direction_to(player.global_position) * speed
	else:
		velocity = Vector2(0,0)
	


func _on_enemy_2_hurtbox_area_entered(area: Area2D) -> void:
	var parent_node = area.get_parent()
	if parent_node.name == "Player":
		PlayerStats.playerHealth -= 1


func _on_detection_area_area_entered(area: Area2D) -> void:
	if area.is_in_group("playerHurtbox"):
		playerDetected = true


func _on_detection_area_area_exited(area: Area2D) -> void:
	if area.is_in_group("playerHurtbox"):
		playerDetected = false
