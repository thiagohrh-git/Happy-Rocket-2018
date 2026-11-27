extends Node

@export var Plutonium: PackedScene
@onready var spawn_position = get_node("SpawnPosition")

var time_to_spawn

func _ready():
	time_to_spawn = get_node("TimeToSpawn")
	randomize()
	
	if time_to_spawn.is_stopped():
		time_to_spawn.start()

func _on_TimeToSpawn_timeout():
	# Should Spawn a plutonium
	var new_plutonium = Plutonium.instantiate()
	new_plutonium.global_position = spawn_position.global_position
	new_plutonium.global_position.x += randi_range(-400, 400)
	new_plutonium.global_position.y += randi_range(-250, 250)
	add_child(new_plutonium)
