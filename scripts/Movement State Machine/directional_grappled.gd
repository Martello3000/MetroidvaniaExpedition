extends State



func Enter():
	pass


func Update(_delta:float):
	if Input.is_action_just_pressed("jump"):
		state_transition.emit(self, "Jump")
	
	if Input.is_action_just_pressed("aim_down"):
		state_transition.emit(self, "Fall")


func Exit():
	GlobalVariables.can_move = true
	pass
