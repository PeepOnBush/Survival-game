extends StaticBody2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _ready() -> void:
	fallFromTree()
	pass

func fallFromTree() -> void:
	animation_player.play("falling_from_tree")
	await get_tree().create_timer(1.5).timeout
	animation_player.play("fade")
	print("+1 apple")
	pass
