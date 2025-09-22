extends NodeState

@export var player: Player
@export var animated_sprite_2d: AnimatedSprite2D
@export var max_speed: float = 60.0         # 🟢 Меньше скорость
@export var acceleration: float = 6.0       # 🟢 Мягче ускорение

var velocity: Vector2 = Vector2.ZERO
var last_direction: Vector2 = Vector2.DOWN

func _on_process(_delta: float) -> void:
	pass

func _on_physics_process(delta: float) -> void:
	var input_direction: Vector2 = GameInputEvents.movement_input().normalized()

	# Плавное ускорение
	velocity = velocity.lerp(input_direction * max_speed, acceleration * delta)

	# Заставим скорость опускаться до 0, если очень малая (чтобы не "полз")
	if velocity.length() < 2.0 and input_direction == Vector2.ZERO:
		velocity = Vector2.ZERO

	player.velocity = velocity
	player.move_and_slide()

	# Обновим направление игрока
	if input_direction != Vector2.ZERO:
		player.player_direction = input_direction
		last_direction = input_direction
		_play_walk_animation(input_direction)
	else:
		animated_sprite_2d.stop()
		animated_sprite_2d.frame = 0

func _on_next_transitions() -> void:
	if !GameInputEvents.is_movement_input():
		transition.emit("Idle")

func _on_enter() -> void:
	pass

func _on_exit() -> void:
	animated_sprite_2d.stop()

func _play_walk_animation(direction: Vector2) -> void:
	if direction.y < 0:
		_play_if_not_playing("walk_back")
	elif direction.y > 0:
		_play_if_not_playing("walk_front")
	elif direction.x != 0:
		if direction.x > 0:
			_play_if_not_playing("walk_right")
		else:
			_play_if_not_playing("walk_left")

func _play_if_not_playing(name: String) -> void:
	if animated_sprite_2d.animation != name or !animated_sprite_2d.is_playing():
		animated_sprite_2d.play(name)
