class_name Frank
extends Node2D


func speak_with(dialogue: String):
	var resource = preload("res://dialogue.dialogue")
	DialogueManager.show_example_dialogue_balloon(resource, dialogue)
