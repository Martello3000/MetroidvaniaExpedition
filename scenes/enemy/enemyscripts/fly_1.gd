extends Enemy
class_name Fly

var target: CharacterBody2D = null
@export var navAgent: NavigationAgent2D
@export var positionResetTimer: Timer
@export var LOS: RayCast2D

@export var speed = 10000
var has_target: bool = false

var LOSresult
func _physics_process(delta: float) -> void:
	super(delta)
	
	#Muda posttrocessing quando tiver line of sight com player
	#corridorfunnel é mais smooth soq trava em cantos
	#edgecentered usa somente centro dos grids ent desvia bem, mas qdo n tem obstaculos é bem duro? se isso faz sentido 
	if LOS.is_colliding():
		LOSresult = LOS.get_collider()
		if LOSresult.name == "Player":
			navAgent.path_postprocessing = NavigationPathQueryParameters2D.PATH_POSTPROCESSING_CORRIDORFUNNEL
		else:
			navAgent.path_postprocessing = NavigationPathQueryParameters2D.PATH_POSTPROCESSING_EDGECENTERED
	
	if target:
		if global_position.distance_to(target.global_position) > 1000:
			has_target = false

func enemy_behaviour(_delta):
	if has_target:
		chase(_delta)
	else:
		wander(_delta)

func _on_detection_area_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		positionResetTimer.start()
		target = body
		navAgent.target_position = target.global_position
		LOS.target_position = target.global_position
		has_target = true


func wander(_delta):
	pass

func chase(_delta):
	var navDirection = to_local(navAgent.get_next_path_position()).normalized()
	velocity = navDirection * speed * _delta
	move_and_slide()


func _on_target_position_reset_timeout() -> void:
	if has_target:
		navAgent.target_position = target.global_position
		LOS.target_position = to_local(target.global_position)

func death():
	queue_free()
