class_name DropPosition
extends Marker2D

@export var accept_id : int

func _draw() -> void:
	draw_circle(Vector2i.ZERO, 75, Color.RED)
	
func select():
	for child in get_tree().get_nodes_in_group("DragMiniGameZone"):
		child.deselect()
	modulate = Color.GREEN

func deselect():
	modulate = Color.WHITE
