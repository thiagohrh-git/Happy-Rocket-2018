extends Node

@onready var HUD = get_node("HUD")
@onready var rocket = get_node("StarShip")

func _process(_delta):
	if Input.is_action_just_pressed("ui_cancel"):
		get_tree().quit()

func _on_Seek_pressed():
	rocket.change_behaviour(0)

func _on_Flee_pressed():
	rocket.change_behaviour(1)

func _on_Wander_pressed():
	rocket.change_behaviour(2)
