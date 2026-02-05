extends Control

@onready var button_1: Button = $Button1
@onready var button_2: Button = $Button2
@onready var button_3: Button = $Button3
@onready var button_4: Button = $Button4
@onready var button_5: Button = $Button5
@onready var button_6: Button = $Button6
@onready var button_7: Button = $Button7
@onready var button_8: Button = $Button8

var correct_order = "56843721"
var current_order = ""


func reset():
	current_order = ""
	button_1.modulate = Color.RED
	button_2.modulate = Color.RED
	button_3.modulate = Color.RED
	button_4.modulate = Color.RED
	button_5.modulate = Color.RED
	button_6.modulate = Color.RED
	button_7.modulate = Color.RED
	button_8.modulate = Color.RED
	await get_tree().create_timer(.5).timeout
	button_1.modulate = Color.WHITE
	button_2.modulate = Color.WHITE
	button_3.modulate = Color.WHITE
	button_4.modulate = Color.WHITE
	button_5.modulate = Color.WHITE
	button_6.modulate = Color.WHITE
	button_7.modulate = Color.WHITE
	button_8.modulate = Color.WHITE


func check():
	if correct_order == current_order:
		Globals.game_controller.complete_task(Globals.CODE_TASK_NAME)


func _on_button_1_pressed() -> void:
	current_order += "1"
	var match_order = correct_order.substr(0, current_order.length())
	if match_order == current_order:
		button_1.modulate = Color.GREEN
		check()
	else:
		reset()


func _on_button_2_pressed() -> void:
	current_order += "2"
	var match_order = correct_order.substr(0, current_order.length())
	if match_order == current_order:
		button_2.modulate = Color.GREEN
		check()
	else:
		reset()


func _on_button_3_pressed() -> void:
	current_order += "3"
	var match_order = correct_order.substr(0, current_order.length())
	if match_order == current_order:
		button_3.modulate = Color.GREEN
		check()
	else:
		reset()


func _on_button_4_pressed() -> void:
	current_order += "4"
	var match_order = correct_order.substr(0, current_order.length())
	if match_order == current_order:
		button_4.modulate = Color.GREEN
		check()
	else:
		reset()


func _on_button_5_pressed() -> void:
	current_order += "5"
	var match_order = correct_order.substr(0, current_order.length())
	if match_order == current_order:
		button_5.modulate = Color.GREEN
		check()
	else:
		reset()


func _on_button_6_pressed() -> void:
	current_order += "6"
	var match_order = correct_order.substr(0, current_order.length())
	if match_order == current_order:
		button_6.modulate = Color.GREEN
		check()
	else:
		reset()


func _on_button_7_pressed() -> void:
	current_order += "7"
	var match_order = correct_order.substr(0, current_order.length())
	if match_order == current_order:
		button_7.modulate = Color.GREEN
		check()
	else:
		reset()


func _on_button_8_pressed() -> void:
	current_order += "8"
	var match_order = correct_order.substr(0, current_order.length())
	if match_order == current_order:
		button_8.modulate = Color.GREEN
		check()
	else:
		reset()
