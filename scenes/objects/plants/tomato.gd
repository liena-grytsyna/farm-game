extends Node2D

# Загружаем сцену с урожаем помидора
var tomato_harvest_scene = preload("res://scenes/objects/plants/tomato_harvest.tscn")

# Ссылки на узлы в сцене
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var watering_particles: GPUParticles2D = $WateringParticles
@onready var flowering_particles: GPUParticles2D = $FloweringParticles
@onready var growth_cycle_component: GrowthCycleComponent = $FloweringParticles/GrowthCycleComponent
@onready var hurt_component: HurtComponent = $HurtComponent

# Текущее состояние роста и смещение для фрейма томата на спрайте
var growth_state: DataTypes.GrowthStates = DataTypes.GrowthStates.Seed
var start_tomato_frame_offset: int = 6

func _ready() -> void:
	# Выключаем эффекты частиц по умолчанию
	watering_particles.emitting = false
	flowering_particles.emitting = false
	
	# Подключаем сигналы
	hurt_component.hurt.connect(on_hurt)
	growth_cycle_component.crop_maturity.connect(on_crop_maturity)
	growth_cycle_component.crop_harvesting.connect(on_crop_harvesting)
	
	# Если ты хочешь, чтобы растение начало расти сразу — раскомментируй:
	# growth_cycle_component.is_watered = true

func _process(delta: float) -> void:
	# Обновляем текущее состояние роста
	growth_state = growth_cycle_component.get_current_growth_state()
	
	# Устанавливаем правильный кадр спрайта на основе смещения
	sprite_2d.frame = int(growth_state) + start_tomato_frame_offset
	
	# Если зрелость достигнута — включаем эффект цветения
	if growth_state == DataTypes.GrowthStates.Maturity:
		flowering_particles.emitting = true

func on_hurt(hit_damage: int) -> void:
	# Если растение ещё не поливали — запускаем полив
	if !growth_cycle_component.is_watered:
		watering_particles.emitting = true
		await get_tree().create_timer(5.0).timeout
		watering_particles.emitting = false
		growth_cycle_component.is_watered = true

func on_crop_maturity() -> void:
	# При зрелости — включаем частицы цветения
	flowering_particles.emitting = true

func on_crop_harvesting() -> void:
	# Когда урожай готов — создаём объект урожая и удаляем растение
	var tomato_harvest_instance = tomato_harvest_scene.instantiate() as Node2D
	tomato_harvest_instance.global_position = global_position
	get_parent().add_child(tomato_harvest_instance)
	queue_free()
