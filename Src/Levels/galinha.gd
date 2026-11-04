extends AnimatedSprite2D

@export var speed: float = 35.0
@export var patrol_distance: float = 64.0

var _start_x: float
var _direction: float = 1.0


func _ready() -> void:
	_start_x = position.x
	play("D")


func _process(delta: float) -> void:
	if speed <= 0.0 or patrol_distance <= 0.0:
		return

	position.x += _direction * speed * delta

	var right_limit := _start_x + patrol_distance

	if position.x >= right_limit:
		position.x = right_limit
		_direction = -1.0
	elif position.x <= _start_x:
		position.x = _start_x
		_direction = 1.0

	flip_h = _direction < 0.0
