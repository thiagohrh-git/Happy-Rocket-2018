extends "res://Scripts/Canon.gd"

@export var random_speed: bool = false

func shoot(_target = null):
	if direction != null:
		var new_monster = spawn_object.instantiate()
		new_monster.position = Vector2(0, 0)
		$BulletContainer.add_child(new_monster)
		var shot_speed := speed
		if random_speed:
			shot_speed = randi_range(50, max(speed, 1) + 50)
		new_monster.start(direction, shot_speed)
