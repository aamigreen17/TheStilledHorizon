extends CanvasLayer

@onready var panel_container : PanelContainer = $PanelContainer
@onready var animation_player : AnimationPlayer = $AnimationPlayer

func _ready() -> void:
	panel_container.visible = false

func fade_in():
	panel_container.visible = true
	animation_player.play("fade_in")

func fade_out():
	animation_player.play("fade_out")

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "fade_in":
		fade_out()
	elif anim_name == "fade_out":
		if (Globals.game_controller.gui != null):
			Globals.game_controller.change_gui_scene("")
		panel_container.visible = false
