extends State

@export var MStateMachine: Node
@export var player: CharacterBody2D

func Enter():
	pass

func Update(_delta:float):
	
	if Input.is_action_just_pressed("attack") and GlobalVariables.can_move:
		if Input.is_action_pressed("aim_down") and !player.is_on_floor():
			free_state_transition.emit(self, "DownAttack")
		elif Input.is_action_pressed("aim_up"):
			free_state_transition.emit(self, "UpAttack")
		else:
			free_state_transition.emit(self, "FowardAttack")
	

	
	if Input.is_action_just_pressed("directionalGrapple") and PlayerStats.hookCharges > 0 and GlobalVariables.can_move:
		PlayerStats.hookCharges -= 1
		free_state_transition.emit(self, "DirectionalPreview")

func Exit():
	pass
