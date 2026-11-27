extends Node

@export var emote_machine: PackedScene
var emotes = null

var starship = null

enum STATES { seek, flee, wander }
enum ANIMATIONS { hmm, no1, rice, swt, shit, diz }

var current_state = STATES.wander

var plutonium_list: Array = []
var enemy_list: Array = []

func _ready():
	if starship == null:
		var ships = get_tree().get_nodes_in_group("starship")
		if not ships.is_empty():
			starship = ships[0]
			starship.saw_this.connect(saw_something)
			starship.successful_escape.connect(successful_escape)
			
			# For the emotes:
			var new_emote_machine = emote_machine.instantiate()
			add_child(new_emote_machine)
			new_emote_machine.set_up_ship(starship)
			emotes = new_emote_machine

func _process(_delta):
	if not enemy_list.is_empty() and starship.get_state() != STATES.flee:
		starship.change_behaviour(STATES.flee, enemy_list.front())
		enemy_list.front().death.connect(starship.escaped_target)
	elif not plutonium_list.is_empty() and starship.get_state() == STATES.wander:
		starship.change_behaviour(STATES.seek, plutonium_list.front())

func saw_something(object):
	if object.is_in_group("enemy"):
		# Should do seek
		if not enemy_list.has(object):
			enemy_list.push_back(object)
			object.death.connect(something_dies)
			emotes.play_animation(ANIMATIONS.shit)
			# print(enemy_list.size())
	elif object.is_in_group("plutonium"):
		# Should do avoid
		if not plutonium_list.has(object):
			if randi() % 2:
				emotes.play_animation(ANIMATIONS.rice)
			plutonium_list.push_back(object)
			object.death.connect(something_dies)
			# print(plutonium_list.size())
	else:
		# print("Dunno what i saw man")
		pass

func something_dies(object):
	if object.is_in_group("plutonium"):
		var idx = plutonium_list.find(object)
		if idx != -1:
			plutonium_list.remove_at(idx)
		if randi() % 2:
			emotes.play_animation(ANIMATIONS.no1)
	if object.is_in_group("enemy"):
		var idx = enemy_list.find(object)
		if idx != -1:
			enemy_list.remove_at(idx)

func successful_escape():
	emotes.play_animation(ANIMATIONS.hmm)
	enemy_list.clear()
	starship.escaped_target(null)
