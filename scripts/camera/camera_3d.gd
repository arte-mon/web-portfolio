extends Camera3D

@export var mouse_sensitivity: float = 0.002

# Ограничения поворота
@export var horizontal_limit: float = 45.0
@export var vertical_limit: float = 25.0

var rotation_x: float = 0.0
var rotation_y: float = 0.0


func _ready():
	#Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE


func _input(event):
	if event is InputEventMouseMotion:
		rotation_y -= event.relative.x * mouse_sensitivity
		rotation_x -= event.relative.y * mouse_sensitivity

		# Ограничение углов поворота
		rotation_y = clamp(
			rotation_y,
			deg_to_rad(-horizontal_limit),
			deg_to_rad(horizontal_limit)
		)

		rotation_x = clamp(
			rotation_x,
			deg_to_rad(-vertical_limit),
			deg_to_rad(vertical_limit)
		)

		rotation = Vector3(rotation_x, rotation_y, 0)


func _unhandled_input(event):
	if event.is_action_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
