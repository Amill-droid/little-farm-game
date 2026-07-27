extends Sprite2D

@onready var hurt_component: HurtComponent = $HurtComponent
@onready var damage_component: DamageComponent = $DamageComponent

#connect to the stone scene to create a collectable stone
var stone_scene = preload("res://game/scenes/objects/rocks/stone.tscn")

func _ready() -> void:
	hurt_component.hurt.connect(on_hurt)
	#print("stone ready")
	damage_component.max_damage_reached.connect(on_max_damage_reached)
	
	
func on_hurt(hit_damage: int) -> void:
	damage_component.apply_damage(hit_damage)
	#print("stone hit")
	#shake when hit - call shake shader
	material.set_shader_parameter("shake_intensity", 0.3)
	#print("shake")
	await get_tree().create_timer(0.5).timeout
	material.set_shader_parameter("shake_intensity", 0.0)
	#print("stop shake")
func on_max_damage_reached() -> void:
	call_deferred("add_stone_scene") # wait to add stone until after queue free
	queue_free()

func add_stone_scene() -> void:
	var stone_instance = stone_scene.instantiate() as Node2D
	stone_instance.global_position = global_position # stone position = rock position
	get_parent().add_child(stone_instance) # add stone to rock instance
