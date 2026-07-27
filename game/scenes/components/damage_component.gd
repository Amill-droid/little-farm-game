class_name DamageComponent
extends Node2D

@export var max_damage = 1
@export var current_damage = 0

signal max_damage_reached

#sets a limit on current damage amount, from 0 to max damage 
#by "clamping" between two values
func apply_damage(damage: int) -> void:
	current_damage = clamp(current_damage + damage, 0 , max_damage)

	if current_damage == max_damage:
		max_damage_reached.emit()
