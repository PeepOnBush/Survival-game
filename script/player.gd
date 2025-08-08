extends CharacterBody2D

@export var inventory : Inventory

var speed : float = 100.0
var player_state : String = ""
var bow_equipped : bool = false
var bow_cool_down : bool = true
var arrow = preload("res://scene/arrow.tscn")
var player_mouse_location = null
@onready var animation: AnimatedSprite2D = $AnimatedSprite2D


func _ready() -> void:
	pass

@warning_ignore("unused_parameter")
func _physics_process(delta: float) -> void:
	player_mouse_location = get_global_mouse_position() - self.position
	var direction = Input.get_vector("left","right","up","down")
	
	if direction.x == 0 and direction.y == 0:
		player_state = "idle"
	elif direction.x != 0 or direction.y != 0:
		player_state = "walking"
	
	velocity = direction * speed 
	move_and_slide()
	if Input.is_action_just_pressed("interact"):
		if bow_equipped:
			bow_equipped = false
		else :
			bow_equipped = true
	var mouse_position = get_global_mouse_position()
	$Marker2D.look_at(mouse_position)
	
	if Input.is_action_just_pressed("shoot") and bow_equipped and bow_cool_down:
		bow_cool_down = false
		var arrow_instance = arrow.instantiate()
		arrow_instance.rotation = $Marker2D.rotation
		arrow_instance.global_position =  $Marker2D.global_position
		add_child(arrow_instance)
		await get_tree().create_timer(0.4).timeout
		bow_cool_down = true
	playAnim(direction)
	pass

func playAnim(dir) -> void:
	if !bow_equipped:
		speed = 100.0
		if player_state == "idle":
			animation.play("idle")
		if player_state == "walking":
			if dir.x == 1:
				animation.play("walk_right")
			if dir.x == -1:
				animation.play("walk_left")
			if dir.y == 1:
				animation.play("walk_down")
			if dir.y == -1:
				animation.play("walk_up")
			if dir.x > 0.5 and dir.y < -0.5:
				animation.play("walk_up_right")
			if dir.x > 0.5 and dir.y > 0.5:
				animation.play("walk_down_right")
			if dir.x < -0.5 and dir.y > 0.5:
				animation.play("walk_down_left")
			if dir.x < -0.5 and dir.y < -0.5:
				animation.play("walk_up_left")
	if bow_equipped:
		speed = 0
		if player_mouse_location.x >= -25 and player_mouse_location.x <= 25 and player_mouse_location.y < 0:
			$AnimatedSprite2D.play("bow_attack_up")
		if player_mouse_location.y >= -25 and player_mouse_location.y <= 25 and player_mouse_location.x > 0:
			$AnimatedSprite2D.play("bow_attack_right")
		if player_mouse_location.x >= -25 and player_mouse_location.x <= 25 and player_mouse_location.y > 0:
			$AnimatedSprite2D.play("bow_attack_down")
		if player_mouse_location.y >= -25 and player_mouse_location.y <= 25 and player_mouse_location.x < 0:
			$AnimatedSprite2D.play("bow_attack_left")
			
		if player_mouse_location.x >= 25 and player_mouse_location.y <= -25:
			$AnimatedSprite2D.play("bow_attack_up_right")
		if player_mouse_location.x >= 0.5 and player_mouse_location.y >= 25:
			$AnimatedSprite2D.play("bow_attack_down_right")
		if player_mouse_location.x <= -0.5 and player_mouse_location.y >= 25:
			$AnimatedSprite2D.play("bow_attack_left_down")
		if player_mouse_location.x <= -25 and player_mouse_location.y <= -25:
			$AnimatedSprite2D.play("bow_attack_up_left")
		pass
	pass

func player():
	pass

func collect(item) -> void:
	inventory.insert(item)
	pass
