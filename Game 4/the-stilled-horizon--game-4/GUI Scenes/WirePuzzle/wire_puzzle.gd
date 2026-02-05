extends Control

@onready var red_left: Area2D = $RedLeft
@onready var red_right: Area2D = $RedRight
@onready var green_left: Area2D = $GreenLeft
@onready var green_right: Area2D = $GreenRight
@onready var blue_left: Area2D = $BlueLeft
@onready var blue_right: Area2D = $BlueRight
@onready var yellow_left: Area2D = $YellowLeft
@onready var yellow_right: Area2D = $YellowRight

@onready var broken_green: TextureRect = $"Broken Green"
@onready var broken_red: TextureRect = $"Broken Red"
@onready var broken_yellow: TextureRect = $"Broken Yellow"
@onready var broken_blue: TextureRect = $"Broken Blue"
@onready var fixed_yellow: TextureRect = $"Fixed Yellow"
@onready var fixed_red: TextureRect = $"Fixed Red"
@onready var fixed_blue: TextureRect = $"Fixed Blue"
@onready var fixed_green: TextureRect = $"Fixed Green"

var line: Line2D = null
var connection: CONNECTIONS
var colliders: Array[Area2D]

enum CONNECTIONS {
	RED_LEFT,
	RED_RIGHT,
	YELLOW_LEFT,
	YELLOW_RIGHT,
	GREEN_LEFT,
	GREEN_RIGHT,
	BLUE_LEFT,
	BLUE_RIGHT
}


func _process(_delta: float) -> void:
	if !visible:
		return
	if red_left.get_overlapping_areas().size() > 0:
		draw_checking_line(CONNECTIONS.RED_LEFT)
		red_left.get_overlapping_areas()[0].queue_free()
	elif red_right.get_overlapping_areas().size() > 0:
		draw_checking_line(CONNECTIONS.RED_RIGHT)
		red_right.get_overlapping_areas()[0].queue_free()
	elif green_left.get_overlapping_areas().size() > 0:
		draw_checking_line(CONNECTIONS.GREEN_LEFT)
		green_left.get_overlapping_areas()[0].queue_free()
	elif green_right.get_overlapping_areas().size() > 0:
		draw_checking_line(CONNECTIONS.GREEN_RIGHT)
		green_right.get_overlapping_areas()[0].queue_free()
	elif blue_left.get_overlapping_areas().size() > 0:
		draw_checking_line(CONNECTIONS.BLUE_LEFT)
		blue_left.get_overlapping_areas()[0].queue_free()
	elif blue_right.get_overlapping_areas().size() > 0:
		draw_checking_line(CONNECTIONS.BLUE_RIGHT)
		blue_right.get_overlapping_areas()[0].queue_free()
	elif yellow_left.get_overlapping_areas().size() > 0:
		draw_checking_line(CONNECTIONS.YELLOW_LEFT)
		yellow_left.get_overlapping_areas()[0].queue_free()
	elif yellow_right.get_overlapping_areas().size() > 0:
		draw_checking_line(CONNECTIONS.YELLOW_RIGHT)
		yellow_right.get_overlapping_areas()[0].queue_free()


func _physics_process(_delta: float) -> void:
	if !visible:
		return
	if line != null:
		line.set_point_position(1, get_global_mouse_position())


func _input(_event: InputEvent) -> void:
	if !visible:
		return
	if Input.is_action_just_pressed("Move"):
		var circle = CircleShape2D.new()
		circle.radius = 5
		
		var collision = CollisionShape2D.new()
		collision.shape = circle
		
		var area = Area2D.new()
		area.global_position = get_global_mouse_position()
		area.add_child(collision)
		add_child(area)
		colliders.append(area)


func draw_checking_line(new_connection: CONNECTIONS):
	if (!visible):
		return
	if line == null:
		line = Line2D.new()
		add_child(line)
		line.add_point(get_global_mouse_position())
		line.add_point(get_global_mouse_position())
		connection = new_connection
	else:
		match connection:
			CONNECTIONS.RED_LEFT:
				if new_connection == CONNECTIONS.RED_RIGHT:
					broken_red.hide()
					fixed_red.show()
				line.queue_free()
			CONNECTIONS.RED_RIGHT:
				if new_connection == CONNECTIONS.RED_LEFT:
					broken_red.hide()
					fixed_red.show()
				line.queue_free()
			CONNECTIONS.YELLOW_LEFT:
				if new_connection == CONNECTIONS.YELLOW_RIGHT:
					broken_yellow.hide()
					fixed_yellow.show()
				line.queue_free()
			CONNECTIONS.YELLOW_RIGHT:
				if new_connection == CONNECTIONS.YELLOW_LEFT:
					broken_yellow.hide()
					fixed_yellow.show()
				line.queue_free()
			CONNECTIONS.GREEN_LEFT:
				if new_connection == CONNECTIONS.GREEN_RIGHT:
					broken_green.hide()
					fixed_green.show()
				line.queue_free()
			CONNECTIONS.GREEN_RIGHT:
				if new_connection == CONNECTIONS.GREEN_LEFT:
					broken_green.hide()
					fixed_green.show()
				line.queue_free()
			CONNECTIONS.BLUE_LEFT:
				if new_connection == CONNECTIONS.BLUE_RIGHT:
					broken_blue.hide()
					fixed_blue.show()
				line.queue_free()
			CONNECTIONS.BLUE_RIGHT:
				if new_connection == CONNECTIONS.BLUE_LEFT:
					broken_blue.hide()
					fixed_blue.show()
				line.queue_free()
	for area in colliders:
		# Make sure the area isn't the PlayerArea
		if area != PlayerCollisionArea:
			area.queue_free()
	colliders.clear()
	check_puzzle()


func check_puzzle():
	if fixed_red.visible and fixed_yellow.visible and \
			fixed_green.visible and fixed_blue.visible:
			Globals.game_controller.complete_task(Globals.WIRE_TASK_NAME)
