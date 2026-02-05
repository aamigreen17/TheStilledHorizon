class_name DraggableObject
extends Node2D

@onready var interact_area : Area2D = $Sprite2D/Area2D

var object_id : int = 0
var selected : bool = false
var rest_point : Vector2
var drop_positions : Array[DropPosition] = []
var value : float

func add_drop_position(drop_position : DropPosition):
	if object_id == drop_position.accept_id:
		drop_positions.append(drop_position)
	if drop_positions.size() != 0:
		rest_point = drop_positions[0].global_position
	
# Check when the mouse clicks the object
func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if Input.is_action_just_pressed("Select"):
		selected = true

func _physics_process(delta: float) -> void:
	if (selected):
		global_position = lerp(global_position, get_global_mouse_position(), 25 * delta)
	else:
		global_position = lerp(global_position, rest_point, 15 * delta)

func _input(event: InputEvent) -> void:
	if Input.is_action_just_released("Select"):
			selected = false
			
			var shortest_dist : float = 75
			for child in drop_positions:
				var distance = global_position.distance_to(child.global_position)
				if distance < shortest_dist:
					rest_point = child.global_position
					shortest_dist = distance
					interact_area.force_update_transform()

func _draw() -> void:
	draw_circle(interact_area.global_position, 5, Color.RED)
