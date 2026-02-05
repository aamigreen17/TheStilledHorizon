class_name PlayerCollisionArea
extends Area2D

func _exit_tree():
	print("Area2D ", name, " exiting tree")
	print("Stack:\n", get_stack())
	pass
