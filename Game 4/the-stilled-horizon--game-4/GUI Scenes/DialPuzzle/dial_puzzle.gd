extends Control

var error : float = 1 # Error between dial rotation and goal rotation

@onready var dial : Dial = $Dial
@onready var wave : FrequencyWave = $FrequencyWave
@onready var goal_rotation : float = randf() * TAU

func _input(_event: InputEvent) -> void:
	if (Input.is_action_just_released("Select")):
		if error < 0.05:
			wave.default_color = Color.GREEN
			Globals.game_controller.complete_task(Globals.DIAL_TASK_NAME)

func _process(_delta: float) -> void:
	var dial_rotation = fmod(dial.total_rotation, TAU)
	if dial_rotation < 0:
		dial_rotation += TAU  # Wrap to [0, TAU)

	# Use shortest angle difference
	var diff = shortest_angle_diff(dial_rotation, goal_rotation)
	error = abs(diff) / PI  # Normalized to [0, 1]

	wave.frequency = wave.max_frequency * error
	var red = Color(1, 0, 0)
	var green = Color(0, 1, 0)
	var t = clamp(1.0 - error, 0.0, 1.0)  # Just in case
	wave.default_color = red.lerp(green, t)

# Helper to get smallest angular difference
func shortest_angle_diff(a: float, b: float) -> float:
	var diff = fmod((a - b + PI), TAU) - PI
	return diff
