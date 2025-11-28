class_name Unit
extends CharacterBody2D

@onready var agent: NavigationAgent2D = $NavigationAgent2D
@onready var fsm = $StateMachine
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var attack_range: Area2D = $Area2D

@export var speed := 200.0
@export var attack_number := 1

var target: Unit = null
var is_target_in_range := false

# single or multi area
# spell
# arrow

func _physics_process(delta):
	fsm.update(delta)

func _ready():
	attack_range.body_entered.connect(_on_range_entered)
	attack_range.body_exited.connect(_on_range_exited)

func get_all_units():
	return get_tree().get_nodes_in_group("units")


func get_closest_unit() -> Unit:
	var closest: Unit = null
	var closest_distance := INF
	
	for u in get_all_units():
		if u == self:
			continue
		var dist = global_position.distance_to(u.global_position)
		if dist < closest_distance:
			closest_distance = dist
			closest = u
	return closest

func _on_range_entered(body):
	if body == target:
		is_target_in_range = true

func _on_range_exited(body):
	if body == target:
		is_target_in_range = false
