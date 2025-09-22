extends PanelContainer
@onready var tool_axe: Button = $MarginContainer/HBoxContainer/ToolAxe
@onready var tool_tilling: Button = $MarginContainer/HBoxContainer/ToolTilling
@onready var tool_watering_can: Button = $MarginContainer/HBoxContainer/ToolWateringCan
@onready var tool_corn: Button = $MarginContainer/HBoxContainer/ToolCorn
@onready var tool_tomato: Button = $MarginContainer/HBoxContainer/ToolTomato
@onready var tool_carrot: Button = $MarginContainer/HBoxContainer/ToolCarrot
@onready var tool_brokkoli: Button = $MarginContainer/HBoxContainer/ToolBrokkoli
@onready var tool_eggplant: Button = $MarginContainer/HBoxContainer/ToolEggplant
@onready var tool_cabbage: Button = $MarginContainer/HBoxContainer/ToolCabbage



func _on_tool_axe_pressed() -> void:
	ToolManager.select_tool(DataTypes.Tools.AxeWood)

func _on_tool_tilling_pressed() -> void:
	ToolManager.select_tool(DataTypes.Tools.TillGround)


func _on_tool_watering_can_pressed() -> void:
	ToolManager.select_tool(DataTypes.Tools.WaterCrops)


func _on_tool_corn_pressed() -> void:
	ToolManager.select_tool(DataTypes.Tools.PlantCorn)


func _on_tool_tomato_pressed() -> void:
	ToolManager.select_tool(DataTypes.Tools.PlantTomato)


func _on_tool_carrot_pressed() -> void:
	ToolManager.select_tool(DataTypes.Tools.PlantCarrot)


func _on_tool_brokkoli_pressed() -> void:
	ToolManager.select_tool(DataTypes.Tools.PlantBrokkoli)


func _on_tool_eggplant_pressed() -> void:
	ToolManager.select_tool(DataTypes.Tools.PlantEggplant)


func _on_tool_cabbage_pressed() -> void:
	ToolManager.select_tool(DataTypes.Tools.PlantCabbage)
