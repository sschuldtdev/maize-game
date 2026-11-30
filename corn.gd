extends Area2D

func _on_body_entered(_body: Node2D) -> void:
	global.currency += global.corn_value * global.total_mult
	queue_free()
