class_name DragSlot
extends TextureRect

signal dropped_data
signal failed_texture_drop(id_type : int)

static var current_drag_id : int = -1

@export var id_type : int = 0
@export var original_texture : Resource

var drag_in_progress : bool = false

func reset_texture():
	if (original_texture != null):
		texture = original_texture

func _get_drag_data(_at_position: Vector2) -> Variant:
	var preview_texture = DragSlot.new()
	preview_texture.id_type = id_type
	preview_texture.texture = texture
	preview_texture.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	preview_texture.size = Vector2(125, 125)
	preview_texture.position = -preview_texture.size / 2.0

	
	var preview = Control.new()
	preview.add_child(preview_texture)
	preview.position -= Vector2(30, 30)
	
	set_drag_preview(preview)

	var drag_data = {
		"texture": texture,
		"id_type": id_type
	}
	
	texture = null  # Optional: Clear texture from source after starting drag
	drag_in_progress = true
	current_drag_id = id_type
	
	return drag_data

func _can_drop_data(_at_position: Vector2, data: Variant) -> bool:
	return typeof(data) == TYPE_DICTIONARY and data.has("texture") and data["texture"] is Texture2D

func _drop_data(at_position: Vector2, data: Variant) -> void:
	drag_in_progress = false

	if _can_drop_data(at_position, data):
		var incoming_id : int = data["id_type"]
		if (incoming_id == id_type):
			texture = data["texture"]
		else:
			failed_texture_drop.emit(incoming_id)
	current_drag_id = -1

# If the player drags the data out of bounds, outside a drag slot, reset the texture
func _notification(what: int) -> void:
	if what == NOTIFICATION_DRAG_END:
		dropped_data.emit()
	if what == NOTIFICATION_DRAG_END and drag_in_progress and !is_drag_successful():
		failed_texture_drop.emit(current_drag_id)
