extends Control

@onready var hbox_container : HBoxContainer = $HBoxContainer
@onready var final_positions : Control = $FinalPositions

func _ready() -> void:
	for child in final_positions.get_children():
		if child is DragSlot:
			child.connect("failed_texture_drop", _replace_texture)
			child.connect("dropped_data", _check_puzzle_status)
	for child in hbox_container.get_children():
		if child is DragSlot:
			child.connect("failed_texture_drop", _replace_texture)
			child.connect("dropped_data", _check_puzzle_status)


func _replace_texture(id : int):
	for child in hbox_container.get_children():
		if child is DragSlot:
			if child.id_type == id and child.original_texture != null:
				child.reset_texture()

func _check_puzzle_status() -> void:
	# If there are any final drag slots that have a missing texture, 
	# the solve signal will not emit
	for child in final_positions.get_children():
		if child is DragSlot:
			if child.texture == null:
				return
	Globals.game_controller.complete_task(Globals.DRAG_TASK_NAME)
