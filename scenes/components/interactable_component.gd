class_name InteractableComponent
extends Area2D

signal interactable_activated
signal interactable_deactivated


func _on_body_entered(_body: Node2D) -> void:
	interactable_activated.emit()
	print("Something entered the zone")


func _on_body_exited(_body: Node2D) -> void:
	interactable_deactivated.emit()
	print("Something went into the zone")
