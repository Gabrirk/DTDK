extends "res://Units/state_machine/BaseState.gd"

func enter():
	print('debug :: move_state')
	_update_path()
	unit.sprite.play("walk")

func update(_delta):
	if not unit.target:
		fsm.change_state("IdleState")
		return
	
	if unit.is_target_in_range:
		unit.velocity = Vector2.ZERO
		fsm.change_state("AttackState")
		return
	# update path sometimes
	_update_path()

	# Get next navigation step
	var next_pos = unit.agent.get_next_path_position()
	var dir = (next_pos - unit.global_position).normalized()
	
	if dir.x > 0:
		unit.sprite.flip_h = false
	elif dir.x < 0:
		unit.sprite.flip_h = true

	unit.velocity = dir * unit.speed
	unit.move_and_slide()

	# Stop if close enough
	#if unit.global_position.distance_to(unit.target.global_position) < 100:
	#	unit.velocity = Vector2.ZERO
	#	fsm.change_state("IdleState")

func _update_path():
	# Call only sometimes if you want optimization
	unit.agent.set_target_position(unit.target.global_position)
