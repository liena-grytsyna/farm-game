extends Node2D

var corn_harvest_scene = preload("res://scenes/objects/plants/corn_harvest.tscn")

@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var watering_particles: GPUParticles2D = $WateringParticles
@onready var flowering_particles: GPUParticles2D = $FloweringParticles
@onready var growth_cycle_component: GrowthCycleComponent = $GrowthCycleComponent
@onready var hurt_component: HurtComponent = $HurtComponent

var growth_state: DataTypes.GrowthStates = DataTypes.GrowthStates.Seed


func _ready() -> void:
	watering_particles.emitting = false
	flowering_particles.emitting = false
	
	hurt_component.hurt.connect(on_hurt)
	growth_cycle_component.crop_maturity.connect(on_crop_maturity)
	growth_cycle_component.crop_harvesting.connect(on_crop_harvesting)

	# Убедимся, что region включен
	sprite_2d.region_enabled = true

	# Обновим спрайт сразу при запуске
	update_sprite()


func _process(delta: float) -> void:
	# Обновляем текущую стадию роста из компонента
	growth_state = growth_cycle_component.get_current_growth_state()
	
	# Обновляем отображение спрайта
	update_sprite()

	# Включаем частицы цветения при зрелости
	if growth_state == DataTypes.GrowthStates.Maturity:
		flowering_particles.emitting = true


func update_sprite() -> void:
	# Получаем ширину одного кадра (по горизонтали)
	var frame_width = sprite_2d.region_rect.size.x
	
	# Устанавливаем позицию региона по x в зависимости от стадии роста
	sprite_2d.region_rect.position.x = frame_width * int(growth_state)


func on_hurt(hit_damage: int) -> void:
	if !growth_cycle_component.is_watered:
		watering_particles.emitting = true
		await get_tree().create_timer(5.0).timeout
		watering_particles.emitting = false
		growth_cycle_component.is_watered = true


func on_crop_maturity() -> void:
	flowering_particles.emitting = true


func on_crop_harvesting() -> void:
	var corn_harvest_instance = corn_harvest_scene.instantiate() as Node2D
	corn_harvest_instance.global_position = global_position
	get_parent().add_child(corn_harvest_instance)
	queue_free()
