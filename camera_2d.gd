extends Camera2D

@export var target: RigidBody2D
@export var smooth_speed: float = 8.0

func _process(delta: float) -> void:
	if target == null:
		return
	global_position = global_position.lerp(target.global_position, 1.0 - exp(-smooth_speed * delta))
