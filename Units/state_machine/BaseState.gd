extends Node

var unit: Unit
var fsm

func _ready():
	unit = owner
	fsm = get_parent()
	if unit == null:
		push_error("ERROR: This state is not inside a Unit!")
	fsm = get_parent()

func enter(): pass
func exit(): pass

#Funcoes para todos
func update(_delta): pass
