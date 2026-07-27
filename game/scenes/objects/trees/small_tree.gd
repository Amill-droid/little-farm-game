extends Sprite2D

@onready var hurt_component: HurtComponent = $HurtComponent
@onready var damage_component: DamageComponent = $DamageComponent

#connect to the log scene to create a collectable log
var log_scene = preload("res://game/scenes/objects/trees/log.tscn")

func _ready() -> void:
	hurt_component.hurt.connect(on_hurt)
	damage_component.max_damage_reached.connect(on_max_damage_reached)
	
	
func on_hurt(hit_damage: int) -> void:
	damage_component.apply_damage(hit_damage)
	#shake when hit - call tree_shake shader
	material.set_shader_parameter("shake_intensity", 0.5)
	#print("shake")
	await get_tree().create_timer(1.0).timeout
	material.set_shader_parameter("shake_intensity", 0.0)
	#print("stop shake")

func on_max_damage_reached() -> void:
	call_deferred("add_log_scene") # wait to add log until after queue free
	print("max damage reached")
	queue_free()

func add_log_scene() -> void:
	var log_instance = log_scene.instantiate() as Node2D
	log_instance.global_position = global_position # log position = tree position
	get_parent().add_child(log_instance) # add log to tree instance
