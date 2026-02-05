class_name GameController
extends Node2D

@warning_ignore("unused_signal")
signal play_win

@export var world_2d : Node2D
@export var gui : Control

var current_world_scene : World
var current_gui_scene : Control

@onready var player : Player = $Player
@onready var game_state_manager : GameStateManager = $GameStateManager
@onready var frank: Frank = $Frank
@onready var aria: Aria = $Aria
@onready var music: AudioStreamPlayer2D = $Music
@onready var win_sfx: AudioStreamPlayer2D = $WinSFX


func _init() -> void:
	Globals.game_controller = self

func _ready() -> void:
	current_world_scene = $World2D/LabRoom
	player.construct_astar(current_world_scene.tile_map)
	TransitionScreen.transition_to_normal()
	music.play()
	
	DialogueManager.dialogue_ended.connect(check_end)
	
func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("Close"):
		if current_gui_scene != null:
			change_gui_scene("")
	
func change_2d_scene(world_name : String) -> void:
	
	if current_world_scene != null:
		current_world_scene.visible = false
		
	var new_world : World = world_2d.get_node(world_name)
	if new_world != null:
		
		if (world_name != "LabRoom"):
			frank.visible = false
			aria.hide()
		else:
			frank.visible = true
			aria.show()
		
		new_world.visible = true
		current_world_scene = new_world

func change_gui_scene(gui_name : String) -> void:
	if current_gui_scene != null:
		current_gui_scene.visible = false
		
	var new_gui : Control = gui.get_node(gui_name)
	if new_gui != null:
		new_gui.visible = true
		current_gui_scene = new_gui
		player.can_move = false
	else:
		player.can_move = true

## Called by the door objects to tell the controller to switch scenes
## Begin Fade transition, switch scenes, set player position correct, reconstruct astar then fade out
func enter_room(room_name : String, player_position : Vector2i):
	player.stop_moving()
	player.can_move = false
	TransitionScreen.transition_to_black()
	await TransitionScreen.on_transition_finished
	change_2d_scene(room_name)
	# Convert to world space and apply offset
	@warning_ignore("narrowing_conversion", "integer_division")
	player.position = player_position * Globals.grid_size + (Vector2i(Globals.grid_size / 2, Globals.grid_size / 2))
	player.construct_astar(current_world_scene.tile_map)


func start_puzzle(puzzle_name : String):
	# Do some checks to see if we are at the correct order for the puzzle
	if (Globals.task_index == 0 and puzzle_name == Globals.TOOLS_TASK_NAME):
		change_gui_scene(puzzle_name)
	elif (Globals.task_index == 1 and puzzle_name == Globals.WIRE_TASK_NAME):
		change_gui_scene(puzzle_name)
	elif (Globals.task_index == 2 and puzzle_name == Globals.DRAG_TASK_NAME):
		change_gui_scene(puzzle_name)
	elif (Globals.task_index == 3 and puzzle_name == Globals.DIAL_TASK_NAME):
		change_gui_scene(puzzle_name)
	elif (Globals.task_index == 4 and puzzle_name == Globals.CODE_TASK_NAME):
		change_gui_scene(puzzle_name)

func complete_task(puzzle_name : String):
	game_state_manager.mark_puzzle_solved(puzzle_name)
	
	
func end_game():
	TransitionScreen.transition_to_black()
	await TransitionScreen.on_transition_finished
	get_tree().change_scene_to_file("res://GUI Scenes/game_complete.tscn")


func check_end(dialogue):
	print(dialogue)
	if game_state_manager.task_index == 5:
		end_game()


func _on_play_win() -> void:
	win_sfx.play()
