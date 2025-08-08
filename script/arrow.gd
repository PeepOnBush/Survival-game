extends Area2D

var speed : float = 300.0

func _ready() -> void:
	set_as_top_level(true)
	pass

func _process(delta: float) -> void:
	position += (Vector2.RIGHT*speed).rotated(rotation) * delta
	pass


func _on_visible_on_screen_enabler_2d_screen_exited() -> void:
	queue_free()
	pass # Replace with function body.
