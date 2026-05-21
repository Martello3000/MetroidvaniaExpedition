extends State

@export var attackAnim: AnimationPlayer
@export var player: CharacterBody2D

func Enter():
	attackAnim.play("foward")


func Update(_delta:float):
	pass


func Exit():
	pass


func _on_right_attack_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("enemy"):
		var parent_node = area.owner
		parent_node.health -= PlayerStats.baseDamage
		parent_node.apply_knockback(player.global_position)
