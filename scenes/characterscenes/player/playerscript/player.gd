extends CharacterBody2D

@export var HurtboxCollision: CollisionShape2D
@export var flippableObjects: Node2D
@export var MovementSM: Node
@export var camera: Camera2D
@export var SwingPreview: Node
@export var hook: Sprite2D
var targets: Array = []
var currentcheckpoint
var reset_position

var KBdirection: Vector2

func _ready() -> void:
	if GlobalVariables.lastCheckpointPosition:
		global_position = GlobalVariables.lastCheckpointPosition
	

func _process(_delta: float) -> void:
	if PlayerStats.playerHealth <= 0:
		MovementSM.force_change_state("Death")

func _physics_process(_delta: float) -> void:
	
	#muda direção do player
	if Input.is_action_pressed("move_left") and Input.is_action_pressed("move_right"):
		pass
	elif Input.is_action_pressed("move_right") and GlobalVariables.can_move:
		flippableObjects.scale.x = 1
	elif Input.is_action_pressed("move_left") and GlobalVariables.can_move:
		flippableObjects.scale.x = -1
	
	if GlobalVariables.can_move == true:
		detect_closest_target()
		if Input.is_action_just_pressed("swingGrapple"):
			if targets.size() > 0:
				lockedTarget.StopLockedOnAnimation()
				hook.visible = true
				hook.global_position = lockedTarget.global_position
				MovementSM.force_change_state("Swinging")



func _on_area_2d_hurtbox_area_entered(area: Area2D) -> void:
	
	if area.is_in_group("enemy") or area.is_in_group("enemyAttack"):
		if area.owner == null:
			PlayerStats.playerHealth -= area.damage
			KBdirection = sign(global_position - area.global_position)
		else:
			PlayerStats.playerHealth -= area.owner.damage
			KBdirection = sign(global_position - area.owner.global_position)
		MovementSM.force_change_state("Knockback")
		
		call_deferred("invul_frames")
		
	if area.is_in_group("checkpoint"):
		PlayerStats.reset_stats()
		GlobalVariables.lastCheckpointPosition = area.global_position
		GlobalVariables.lastCheckpointScene = get_tree().current_scene.scene_file_path
		print(GlobalVariables.lastCheckpointPosition)
		print(GlobalVariables.lastCheckpointScene)


func _on_area_2d_hurtbox_area_exited(_area: Area2D) -> void:
	pass

func set_camera_limits(topLeft: Vector2,bottomRight: Vector2):
	camera.limit_right = int(bottomRight.x)
	camera.limit_top = int(topLeft.y)
	camera.limit_left = int(topLeft.x)
	camera.limit_bottom = int(bottomRight.y)




#detecta alvo do balanço mais próximo e mais alto
var lockedTarget = null
func detect_closest_target():
	var min_dist = INF
	var closest = null
	
	for target in targets:
		
		var dist = global_position.distance_squared_to(target.global_position)
		
		if closest == null:
			min_dist = dist
			closest = target.get_parent()
			continue
		
		if target.global_position.y < closest.global_position.y - 50:
			min_dist = dist
			closest = target.get_parent()
		elif abs(target.global_position.y - closest.global_position.y) <= 50:
			if dist < min_dist:
				min_dist = dist
				closest = target.get_parent()
		
	
	if closest != lockedTarget:
		# Stop old one
		if lockedTarget:
			lockedTarget.StopLockedOnAnimation()
		
		# Start new one
		if closest:
			closest.StartLockedOnAnimation()
		
		lockedTarget = closest
	elif lockedTarget:
		lockedTarget.StartLockedOnAnimation()


#adiciona alvo ao array de alvos dentro da area
func _on_swing_area_area_entered(area: Area2D) -> void:
	if area.name == "SwingTargetArea":
		if !targets.has(area):
			targets.append(area)

#remove alvo do array de alvos dentro da area
func _on_swing_area_area_exited(area: Area2D) -> void:
	if area.name == "SwingTargetArea":
		if targets.has(area):
			area.get_parent().StopLockedOnAnimation()
			targets.erase(area)

func invul_frames():
	HurtboxCollision.disabled = true
	print("colisao desabilitada")
	await get_tree().create_timer(1).timeout
	HurtboxCollision.disabled = false

func on_enter():
	reset_position = position
