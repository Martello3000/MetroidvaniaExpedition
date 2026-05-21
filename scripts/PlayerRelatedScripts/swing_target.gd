extends Node2D



func StartLockedOnAnimation():
	$AnimatedSprite2D.animation = "locked_on"

func StopLockedOnAnimation():
	$AnimatedSprite2D.animation = "default"
