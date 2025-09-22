extends Node

var inventory: Dictionary = {}

signal inventory_changed

func add_collectable(collectable_name: String) -> void:
	if !inventory.has(collectable_name):
		inventory[collectable_name] = 1
	else:
		inventory[collectable_name] += 1

	print("✅ Добавлено:", collectable_name, "→", inventory[collectable_name])
	inventory_changed.emit()
