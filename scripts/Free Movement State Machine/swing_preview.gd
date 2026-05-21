extends State

@export var player: CharacterBody2D
@export var previewCircle: Area2D
@export var hook: Sprite2D
@export var movementStateMachine: Node
var targets: Array = []
var closest



func Enter():
	previewCircle.visible = true


func Update(_delta:float):
	if Input.is_action_just_released("swingGrapple"):
		if targets.size() > 0:
			hook.visible = true
			hook.global_position = closest.global_position
			state_transition.emit(movementStateMachine.current_state, "Swinging")
		free_state_transition.emit(self, "Null")
	if Input.is_action_just_pressed("directionalGrapple"):
		free_state_transition.emit(self, "Null")


func Exit():
	previewCircle.visible = false


func _on_swing_area_area_entered(area: Area2D) -> void:
	if area.name == "SwingTargetArea":
		if !targets.has(area):
			targets.append(area)


func _on_swing_area_area_exited(area: Area2D) -> void:
	if area.name == "SwingTargetArea":
		if targets.has(area):
			targets.erase(area)

func detect_closest_target():
	var min_dist = INF
	for target in targets:
		var dist = player.global_position.distance_squared_to(target.global_position)
		if dist < min_dist:
			min_dist = dist
			closest = target.get_parent()
			closest.StartLockedOnAnimation()
