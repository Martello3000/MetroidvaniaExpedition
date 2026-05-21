extends State

@export var attackAnim: AnimationPlayer
@export var player: CharacterBody2D
@export var movementSM: Node

var downAttackDamage = 0.9

func Enter():
	attackAnim.play("down")


func Update(_delta:float):
	pass


func Exit():
	pass


func _on_down_attack_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("enemy"):
		var parent_node = area.owner
		parent_node.health -= PlayerStats.baseDamage * 0.9
		parent_node.apply_knockback(player.global_position, 300)
		PlayerStats.hookCharges = PlayerStats.maxHookCharges
		movementSM.force_change_state("Jump")
