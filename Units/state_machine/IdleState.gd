extends "res://Units/state_machine/BaseState.gd"

func enter():
	print('debug :: idle_state')
	unit.velocity = Vector2.ZERO
	unit.sprite.play("idle")

func update(_delta):
	var closest = unit.get_closest_unit()

	if closest:
		unit.target = closest
		fsm.change_state("MoveState")
