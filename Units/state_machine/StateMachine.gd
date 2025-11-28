extends Node

var current_state = null

func _ready():
	await get_tree().process_frame
	current_state = get_node("IdleState")
	current_state.enter()

func change_state(new_state_name: String):
	current_state.exit()
	current_state = get_node(new_state_name)
	current_state.enter()

func update(delta):
	if current_state:
		current_state.update(delta)
