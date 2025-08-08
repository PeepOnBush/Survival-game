class_name AppleTree extends Node2D

@onready var growth_timer: Timer = $growth_timer
@onready var animation : AnimatedSprite2D = $AnimatedSprite2D
@onready var marker_2d: Marker2D = $Marker2D

var state = "no_apples"
var player_in_area : bool = false
var apple = preload("res://scene/collectable_apple.tscn")
var player = null
@export var item : InventoryItem

func _ready() -> void:
	if state == "no_apples":
		growth_timer.start()
	pass

func _process(_delta: float) -> void:
	if state == "no_apples":
		animation.play("no_apples")
	if state == "apples":
		animation.play("apples")
		if player_in_area:
			if Input.is_action_just_pressed("interact"):
				state = "no_apples"
				dropApple()
	pass





func _on_growth_timer_timeout() -> void:
	if state == "no_apples":
		state = "apples"
	pass # Replace with function body.


func _on_pickable_area_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		player_in_area = true
		player = body
		print("player entered")
	pass # Replace with function body.


func _on_pickable_area_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		player_in_area = false
		print("player entered")
	pass # Replace with function body.

func dropApple() -> void:
	var apple_instance = apple.instantiate()
	apple_instance.global_position = marker_2d.global_position
	get_parent().add_child(apple_instance)
	player.collect(item)
	await get_tree().create_timer(3).timeout
	growth_timer.start()
	pass
