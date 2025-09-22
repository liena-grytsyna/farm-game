extends PanelContainer

@onready var log_label: Label = $MarginContainer/VBoxContainer/Logs/LogLabel
@onready var stone_label: Label = $MarginContainer/VBoxContainer/Stone/StoneLabel
@onready var egg_label: Label = $MarginContainer/VBoxContainer/Egg/EggLabel
@onready var milk_label: Label = $MarginContainer/VBoxContainer/Milk/MilkLabel
@onready var brokkoli_label: Label = $MarginContainer/VBoxContainer/Brokkoli/BrokkoliLabel
@onready var cabbage_label: Label = $MarginContainer/VBoxContainer/Cabbage/CabbageLabel
@onready var carrot_label: Label = $MarginContainer/VBoxContainer/Carrot/CarrotLabel
@onready var corn_label: Label = $MarginContainer/VBoxContainer/Corn/CornLabel
@onready var tomato_label: Label = $MarginContainer/VBoxContainer/Tomato/TomatoLabel
@onready var eggplant_label: Label = $MarginContainer/VBoxContainer/Eggplant/EggplantLabel

func _ready() -> void:
	InventoryManager.inventory_changed.connect(on_inventory_changed)

func on_inventory_changed() -> void:
	print("🔥 on_inventory_changed вызван")
	var inventory: Dictionary = InventoryManager.inventory



	if inventory.has("log"):
		log_label.text = str(inventory["log"])

	if inventory.has("log"):
		log_label.text = str(inventory["log"])

	if inventory.has("stone"):
		stone_label.text = str(inventory["stone"])

	if inventory.has("egg"):
		egg_label.text = str(inventory["egg"])

	if inventory.has("milk"):
		milk_label.text = str(inventory["milk"])

	if inventory.has("brokkoli"):
		brokkoli_label.text = str(inventory["brokkoli"])

	if inventory.has("cabbage"):
		cabbage_label.text = str(inventory["cabbage"])

	if inventory.has("carrot"):
		carrot_label.text = str(inventory["carrot"])

	if inventory.has("corn"):
		corn_label.text = str(inventory["corn"])

	if inventory.has("tomato"):
		tomato_label.text = str(inventory["tomato"])

	if inventory.has("eggplant"):
		eggplant_label.text = str(inventory["eggplant"])
