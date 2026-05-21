extends State

@export var blackRect: ColorRect
@export var preview: Line2D
@export var movementStateMachine: Node
var last_direction : Vector2

func Enter():
	preview.visible = true
	Engine.time_scale = 0.4
	blackRect.visible = true

func Update(_delta:float):
	previewDirection(_delta)
	
	#retorna para null caso aperte botão direito
	if Input.is_action_just_pressed("swingGrapple"):
		free_state_transition.emit(self, "Null")
	
	#Ativa o gancho no MovementSM e volta para null no FreeMovementSM
	if Input.is_action_just_released("directionalGrapple"):
		state_transition.emit(movementStateMachine.current_state, "DirectionalShooting")
		free_state_transition.emit(self, "Null")

func Exit():
	preview.visible = false
	Engine.time_scale = 1
	blackRect.visible = false

func previewDirection(_delta):
	#Ajusta a posição do preview da corda baseado em input, que depois é usado como referencia no DirectionalShooting State
	last_direction = Input.get_vector("move_left","move_right","aim_up","aim_down")
	last_direction.x = signf(last_direction.x)
	last_direction.y = signf(last_direction.y)
	if last_direction.length() > 0:
		preview.rotation = last_direction.angle()
