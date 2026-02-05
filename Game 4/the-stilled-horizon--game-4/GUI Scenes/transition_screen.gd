extends CanvasLayer

@export var start_black : bool

@onready var color_rect : ColorRect = $ColorRect
@onready var animation_player : AnimationPlayer = $AnimationPlayer

signal on_transition_finished


func _ready():
	if (!start_black):
		color_rect.visible = false
	
	
func transition_to_black():
	color_rect.visible = true
	animation_player.play("fade_to_black")

func transition_to_normal():
	animation_player.play("fade_to_normal")


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "fade_to_black":
		on_transition_finished.emit()
		transition_to_normal()
	elif anim_name == "fade_to_normal":
		color_rect.visible = false
		if (Globals.game_controller != null):
			Globals.game_controller.player.can_move = true
