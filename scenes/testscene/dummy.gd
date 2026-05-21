extends Enemy

var health = 400

func _ready() -> void:
	KBDecay = 2000

func _process(_delta: float) -> void:
	if health <= 0:
		queue_free()

func _physics_process(_delta: float) -> void:
	super(_delta)
	move_and_slide()

func enemy_behaviour(_delta):
	pass


func _on_dummy_hitbox_area_entered(area: Area2D) -> void:
	var parent_node = area.get_parent()
	if parent_node.name == "Player":
		PlayerStats.playerHealth -= 1
