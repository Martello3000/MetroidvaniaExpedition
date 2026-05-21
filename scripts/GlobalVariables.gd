extends Node

const WALK_VELOCITY = 600
var can_move: bool = true

var lastCheckpointPosition
var lastCheckpointScene

func reset_variables():
	can_move = true
