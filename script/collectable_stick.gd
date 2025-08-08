extends StaticBody2D

@export var item : InventoryItem
var player = null

func _on_pickable_area_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		player = body
		playerCollect()
		await get_tree().create_timer(0.1).timeout
		self.queue_free()
	pass # Replace with function body.

func playerCollect() -> void:
	player.collect(item)
	pass
