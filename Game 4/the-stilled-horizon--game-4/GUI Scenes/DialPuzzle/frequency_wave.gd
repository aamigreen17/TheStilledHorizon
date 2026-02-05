class_name FrequencyWave
extends Line2D

@export var num_points : int = 1000
@export var num_freqs : int = 10
@export var max_frequency : float = 100
@export var frequency : float = 100
@export var starting_pos : Vector2i
@export var ending_pos : Vector2i

var offset : float = 0

# Distance between start and finish
var x_dist : float = 100

func _ready() -> void:
	if (starting_pos != null and ending_pos != null):
		x_dist = (ending_pos.x - starting_pos.x) 

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var array := []
	
	for i in range(num_points + 1):
		array.append(Vector2((float(i) / num_points) * x_dist + starting_pos.x, sin((float(i) / num_points * num_freqs) + offset ) * frequency + starting_pos.y))
		
	offset += delta
	points = array;
