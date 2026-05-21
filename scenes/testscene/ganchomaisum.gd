extends Sprite2D

@export var label4: Label
@export var label5: Label

func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("playerHurtbox"):
		PlayerStats.maxHookCharges += 1
		queue_free()
		label4.visible = true
		label5.visible = true
		
