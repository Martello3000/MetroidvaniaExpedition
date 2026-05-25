extends Node
class_name MovementStateMachine

var ATState_name: String
var states : Dictionary = {}
var current_state: State
@export var initial_state : State
@export var FMStateMachine: Node

func _ready() -> void:
	for child in FMStateMachine.get_children():
		if child is State:
			states[child.name.to_lower()] = child
			child.state_transition.connect(change_state)
	for child in get_children():
		if child is State:
			states[child.name.to_lower()] = child
			child.state_transition.connect(change_state)
	
	if initial_state:
		initial_state.Enter()
		current_state = initial_state

func change_state(source_state: State, new_state_name: String):
	if source_state != current_state:
		print("Invalid change_state trying from: " + source_state.name + "but currently in: " + current_state.name)
		return
	var new_state = states.get(new_state_name.to_lower())
	if !new_state:
		print("New state is empty")
		return
	
	if current_state:
		current_state.Exit()
	
	new_state.Enter()
	
	current_state = new_state
	ATState_name = new_state_name

func _process(delta: float) -> void:
	if current_state:
		current_state.Update(delta)

func force_change_state(newState: String):
	call_deferred("change_state", current_state, newState)
