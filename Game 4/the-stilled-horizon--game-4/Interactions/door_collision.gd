extends Area2D

## The name of the room you wish to transition to
@export var next_room_name : String

## The position the player should be at
@export var next_room_position : Vector2i

@export var my_room : String

## Detect when the player enters to collision
func _on_area_entered(_area: Area2D) -> void:
	if (Globals.game_controller.current_world_scene.name == my_room):
		Globals.game_controller.enter_room(next_room_name, next_room_position)
