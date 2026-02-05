class_name Player
extends Node2D

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

@export var collision : PlayerCollisionArea

const SPEED = 5.0

var astar_grid : AStarGrid2D
var current_id_path : Array[Vector2i] = []
var target_position : Vector2
var can_move : bool = true
var is_moving : bool = false

var tile_map_layers : LevelTileMap
	
func construct_astar(tile_map : LevelTileMap) -> void:
	
	tile_map_layers = tile_map
	# Create Astar grid search
	astar_grid = AStarGrid2D.new()
	astar_grid.region = tile_map_layers.terrain_tile_map.get_used_rect()
	astar_grid.cell_size = Vector2(64, 64)
	astar_grid.diagonal_mode = AStarGrid2D.DIAGONAL_MODE_ONLY_IF_NO_OBSTACLES
	astar_grid.update()
	
	# The starting top left of the tilemap (Offset)
	var tile_start_pos : Vector2i = tile_map_layers.terrain_tile_map.get_used_rect().position
	
	# Loop through every spot on the main terrain
	for x in tile_map_layers.terrain_tile_map.get_used_rect().size.x:
		for y in tile_map_layers.terrain_tile_map.get_used_rect().size.y:
			var tile_position : Vector2i = Vector2i(x + tile_start_pos.x, y + tile_start_pos.y)
			
			# Look through the main terrain to see where the floor is and is passable
			var tile_data = tile_map_layers.terrain_tile_map.get_cell_tile_data(tile_position)
			if (tile_data == null or tile_data.get_custom_data("walkable") == false):
				astar_grid.set_point_solid(tile_position, true)
				
			# Look for obstacles that block paths
			tile_data = tile_map_layers.decoration_tile_map.get_cell_tile_data(tile_position)
			if (tile_data != null and tile_data.get_custom_data("walkable") == false):
				astar_grid.set_point_solid(tile_position, true)
				
			# Look for interactables that exist that blocks the player's path
			tile_data = tile_map_layers.interactable_tile_map.get_cell_tile_data(tile_position)
			if (tile_data != null and tile_data.get_custom_data("walkable") == false):
				astar_grid.set_point_solid(tile_position, true)
			
	astar_grid.update()
	
func _physics_process(_delta: float) -> void:
	var velocity: Vector2i
	if (current_id_path.is_empty()):
		sprite.stop()
		return
		
	# Maps the first coordinate in the path to world coordinates
	if (!is_moving):
		target_position = tile_map_layers.terrain_tile_map.map_to_local(current_id_path.front())
		is_moving = true
	
	var new_position = global_position.move_toward(target_position, SPEED)
	velocity = global_position - new_position
	global_position = global_position.move_toward(target_position, SPEED)
	
	if (global_position == target_position):
		current_id_path.pop_front()
		
		if (current_id_path.is_empty() == false):
			target_position = tile_map_layers.terrain_tile_map.map_to_local(current_id_path.front())
		else:
			is_moving = false
			if (Globals.game_controller.game_state_manager.interacted_item.length() != 0):
				Globals.game_controller.game_state_manager.perform_interaction()
	
	# Animating sprite based on movement
	print(velocity)
	if velocity.x < 0:
		sprite.play("walking_right")
	elif velocity.x > 0:
		sprite.play("walking_left")
	else:
		if velocity.y < 0:
			sprite.play("walking_down")
		elif velocity.y > 0:
			sprite.play("walking_up")
		


func _input(_event: InputEvent) -> void:
	
	if Input.is_action_just_pressed("Move") == false:
		return
		
	if (!can_move):
		return
		
	var id_path
	var init_pos : Vector2i
	if (is_moving):
		# Translates the current target position to be in the tile_map's coordinates
		init_pos = tile_map_layers.terrain_tile_map.local_to_map(target_position)
	else:
		# Translates the player's position to be in the tile_map's coordinates
		init_pos = tile_map_layers.terrain_tile_map.local_to_map(global_position)
		
	# Translates the mouse's position to be in the tile_map's coordinates
	var target_pos : Vector2i = tile_map_layers.terrain_tile_map.local_to_map(get_global_mouse_position())
	# Get tile data on the interactable layer
	var tile_data = tile_map_layers.interactable_tile_map.get_cell_tile_data(target_pos)
	# If the player clicked an interactable with an interact position data
	if (tile_data != null):
		# The interactable has an ideal position in order for it to be considered interacted with
		target_pos = find_closest_position_to_interactable(init_pos, target_pos, tile_data)
		# Check if the tile data has data to open a gui
		if (tile_data.get_custom_data("interactable") != null and tile_data.get_custom_data("interactable").length() != 0):
			Globals.game_controller.game_state_manager.interacted_item = tile_data.get_custom_data("interactable")
			# Get the position of the click
			Globals.game_controller.game_state_manager.interacted_coord = tile_map_layers.terrain_tile_map.local_to_map(get_global_mouse_position())
		else:
			Globals.game_controller.game_state_manager.interacted_item = ""
	else:
		Globals.game_controller.game_state_manager.interacted_item = ""

	# Get the path from the player's position to the target's position
	id_path = astar_grid.get_id_path(init_pos, target_pos)
	
	if (id_path.is_empty() == false):
		current_id_path = id_path

func stop_moving() -> void:
	current_id_path = []
	is_moving = false
	
func find_closest_position_to_interactable(init_pos : Vector2i, center_pos: Vector2i, tile_data) -> Vector2i:
	var shortest_length : int = 1000
	var shortest_position : Vector2i = center_pos
	var id_path
	
	# Check to see is an interactable is suppose to be interacted based on the player's position
	# !id_path.is_empty() means a path is possible to that location
	# if the path is shorter than our current shortest path set that to be the new target position
	if (tile_data.get_custom_data("interact_on")):
		id_path = astar_grid.get_id_path(init_pos, center_pos)
		if (!id_path.is_empty() and id_path.size() < shortest_length):
			shortest_length = id_path.size()
			shortest_position = center_pos
	if (tile_data.get_custom_data("interact_left")):
		id_path = astar_grid.get_id_path(init_pos, center_pos + Vector2i(-1, 0))
		if (!id_path.is_empty() and id_path.size() < shortest_length):
			shortest_length = id_path.size()
			shortest_position = center_pos + Vector2i(-1, 0)
	if (tile_data.get_custom_data("interact_right")):
		id_path = astar_grid.get_id_path(init_pos, center_pos + Vector2i(1, 0))
		if (!id_path.is_empty() and id_path.size() < shortest_length):
			shortest_length = id_path.size()
			shortest_position = center_pos + Vector2i(1, 0)
	if (tile_data.get_custom_data("interact_above")):
		id_path = astar_grid.get_id_path(init_pos, center_pos + Vector2i(0, -1))
		if (!id_path.is_empty() and id_path.size() < shortest_length):
			shortest_length = id_path.size()
			shortest_position = center_pos + Vector2i(0, -1)
	if (tile_data.get_custom_data("interact_below")):
		id_path = astar_grid.get_id_path(init_pos, center_pos + Vector2i(0, 1))
		if (!id_path.is_empty() and id_path.size() < shortest_length):
			shortest_length = id_path.size()
			shortest_position = center_pos + Vector2i(0, 1)
	if (tile_data.get_custom_data("interact_offset") != Vector2i(0, 0)):
		# Get the id path based on the offset posiiton (Usually for larger objects)
		id_path = astar_grid.get_id_path(init_pos, center_pos + tile_data.get_custom_data("interact_offset"))
		if (!id_path.is_empty() and id_path.size() < shortest_length):
			shortest_length = id_path.size()
			shortest_position = center_pos + tile_data.get_custom_data("interact_offset")
	return shortest_position
