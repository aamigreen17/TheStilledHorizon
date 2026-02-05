class_name Dial
extends TextureRect

var tracking := false
var prev_angle := 0.0
var total_rotation := 0.0

var center := Vector2.ZERO  # could be global_position of object

func _ready() -> void:
	total_rotation = randf() * TAU
	rotation = total_rotation
	center = position + pivot_offset

func _process(_delta):
	if tracking:
		var mouse_pos = get_global_mouse_position()
		var current_angle = (mouse_pos - center).angle()
		
		var delta_angle = fmod((current_angle - prev_angle + PI), TAU) - PI
		total_rotation += delta_angle
		prev_angle = current_angle

		# Apply rotation (degrees if needed)
		rotation = total_rotation  # in radians

func _input(_event: InputEvent) -> void:
	if (Input.is_action_just_pressed("Select") and (get_global_mouse_position() - center).length() < 165):
		tracking = true
		var mouse_pos = get_global_mouse_position()
		prev_angle = (mouse_pos - center).angle()
	if (Input.is_action_just_released("Select")):
		tracking = false
