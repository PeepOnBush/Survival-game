class_name InventoryUi extends Control

@onready var inv : Inventory = preload("res://inventory/player_inventory.tres")
@onready var slots : Array = $NinePatchRect/GridContainer.get_children()

var is_open : bool = false

func _ready() -> void:
	inv.update.connect(updateSlot)
	updateSlot()
	closeInventory()
	pass

func updateSlot() -> void:
	for i in range(min(inv.slots.size(), slots.size())):
		slots[i].update(inv.slots[i])
	pass

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("inventory"):
		if is_open == true:
			closeInventory()
		else:
			openInventory()
	pass

func closeInventory() -> void:
	visible = false
	is_open = false
	pass

func openInventory() -> void:
	visible = true
	is_open = true
