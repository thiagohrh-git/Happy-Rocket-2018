extends Node

@onready var spawn_time = get_node("SpawnEnemyTime")
@onready var spawners = get_node("Spawners")

@export var max_enemy_number: int = 1

func _ready():
	randomize()
	if spawn_time.is_stopped():
		spawn_time.start()

func fire_away():
	var num = spawners.get_child_count()
	if num > 0:
		var chosen_child = spawners.get_child(randi() % num)
		chosen_child.shoot()

func _on_Pursuit_pressed():
	fire_away()

func _on_SpawnEnemyTime_timeout():
	var enemy_instances = get_tree().get_nodes_in_group("enemy")
	if enemy_instances.size() < max_enemy_number:
		fire_away()
