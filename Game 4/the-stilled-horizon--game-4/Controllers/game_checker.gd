## GameStateManager handles completing tasks and determining the state of the game
class_name GameStateManager
extends Node

@export var game_controller : GameController

## The index for the current task that the player needs to complete
## 0: Tools
## 1: Wires
## 2: Drag
## 3: Dial
## 4: Code
## 5: Completed
var task_index : int = 0

## Used to handle the next dialogue option between first viewing the task and repeated conversation
## false: We haven't started the next task, this dialogue option should be longer
## true: We have already talked to them and should be doing the task, message should be short and to the point
var accepted_task : bool = false

## Stores of the name of the last item the player interacted with.
## If the player stops moving and the variable has a name, perform an
## Action based on the given game state and item name. If the player's
## last click is not an interacted item, do not perform an action
var interacted_item : String = ""
var interacted_coord : Vector2i

var completed_minigame : bool = false
var show_complete_minigame_time : float = 0.0

## Minigame 1 Conditions
var toolbox_found : bool = false
var screwdriver_found : bool = false
var wrench_found : bool = false
var hammer_found : bool = false

func _process(delta: float) -> void:
	if (show_complete_minigame_time > 3.0):
		completed_minigame = false
		show_complete_minigame_time = 0
		if game_controller.gui != null:
			game_controller.change_gui_scene("")
	if (completed_minigame):
		show_complete_minigame_time += delta

func perform_interaction() -> void:
	if (interacted_item.length() == 0):
		return
	var event = interacted_item # Just to shorten the word down
	var frank: Frank = game_controller.frank
	match (task_index):
		# Tools
		0:
			if event == "Frank" or event == "Aria":
				if accepted_task == false:
					frank.speak_with("start_dialogue1")
					accepted_task = true
				else:
					frank.speak_with("repeat_dialogue1")
			if (event == "Toolbox" and !toolbox_found):
				toolbox_found = true
				game_controller.current_world_scene.tile_map.interactable_tile_map.set_cell(interacted_coord, -1)
			elif (event == "Screwdriver" and !screwdriver_found):
				screwdriver_found = true
				game_controller.current_world_scene.tile_map.interactable_tile_map.set_cell(interacted_coord, -1)
			elif (event == "Wrench" and !wrench_found):
				wrench_found = true
				game_controller.current_world_scene.tile_map.interactable_tile_map.set_cell(interacted_coord, -1)
			elif (event == "Hammer" and !hammer_found):
				hammer_found = true
				game_controller.current_world_scene.tile_map.interactable_tile_map.set_cell(interacted_coord, -1)
			
			if (toolbox_found and screwdriver_found and wrench_found and hammer_found):
				mark_puzzle_solved(Globals.TOOLS_TASK_NAME)
		# Wires
		1:
			if event == "Frank" or event == "Aria":
				if accepted_task == false:
					frank.speak_with("start_dialogue2")
					accepted_task = true
				else:
					frank.speak_with("repeat_dialogue2")
			if (event == "Wires" and accepted_task):
				game_controller.change_gui_scene("WirePuzzle")
		# Drag
		2:
			if event == "Frank" or event == "Aria":
				if accepted_task == false:
					frank.speak_with("start_dialogue3")
					accepted_task = true
				else:
					frank.speak_with("repeat_dialogue3")
			if (event == "Machine" and accepted_task):
				game_controller.change_gui_scene("DragPuzzle")
		# Dial
		3:
			if event == "Frank" or event == "Aria":
				if accepted_task == false:
					frank.speak_with("start_dialogue4")
					accepted_task = true
				else:
					frank.speak_with("repeat_dialogue4")
			if (event == "Machine" and accepted_task):
				game_controller.change_gui_scene("DialPuzzle")
		# Code
		4:
			if event == "Frank" or event == "Aria":
				if accepted_task == false:
					frank.speak_with("start_dialogue5")
					accepted_task = true
				else:
					frank.speak_with("repeat_dialogue5")
			if (event == "Computer" and accepted_task):
				game_controller.change_gui_scene("CodePuzzle")
		# Completed
		5:
			if event == "Frank" or event == "Aria":
				frank.speak_with("start_dialogue6")

func mark_puzzle_solved(puzzle_name : String):
	if (task_index == 0 and puzzle_name == Globals.TOOLS_TASK_NAME):
		task_index += 1
		accepted_task = false
		completed_minigame = true
		TaskCompleteDisplay.fade_in()
		game_controller.play_win.emit()
	elif (task_index == 1 and puzzle_name == Globals.WIRE_TASK_NAME):
		task_index += 1
		accepted_task = false
		completed_minigame = true
		TaskCompleteDisplay.fade_in()
		game_controller.play_win.emit()
	elif (task_index == 2 and puzzle_name == Globals.DRAG_TASK_NAME):
		task_index += 1
		accepted_task = false
		completed_minigame = true
		TaskCompleteDisplay.fade_in()
		game_controller.play_win.emit()
	elif (task_index == 3 and puzzle_name == Globals.DIAL_TASK_NAME):
		task_index += 1
		accepted_task = false
		completed_minigame = true
		TaskCompleteDisplay.fade_in()
		game_controller.play_win.emit()
	elif (task_index == 4 and puzzle_name == Globals.CODE_TASK_NAME):
		task_index += 1
		accepted_task = false
		completed_minigame = true
		TaskCompleteDisplay.fade_in()
		game_controller.play_win.emit()
	print(task_index)
