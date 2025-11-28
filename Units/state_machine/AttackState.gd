extends "res://Units/state_machine/BaseState.gd"

func enter():
	print('debug :: attack_state')
	if unit.attack_number == 1:
		unit.sprite.play("attack_01")
	elif unit.attack_number == 2:
		unit.sprite.play("attack_02")
	elif unit.attack_number == 3:
		unit.sprite.play("attack_03")
	await unit.sprite.animation_finished
	fsm.change_state("IdleState")
	
