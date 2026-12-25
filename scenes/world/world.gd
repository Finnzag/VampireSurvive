class_name World
extends Node2D


const BULLET_SCENE = preload("res://scenes/bullet/bullet.tscn")
const DAMAGE_LABEL = preload("res://scenes/damage_label_indicator/damage_label_indicator.tscn")

func _ready() -> void:
	for enemy in get_tree().get_nodes_in_group("Enemy"):
		enemy.damage_indicator.connect(_show_damage) 

func _on_player_weapon_fired(bullet_global_position: Vector2, bullet_global_rotation: float, bullet_damage: int) -> void:
	var bullet := BULLET_SCENE.instantiate() as Bullet
	add_child(bullet)
	bullet.global_position = bullet_global_position
	bullet.global_rotation = bullet_global_rotation
	bullet.damage = bullet_damage

func _show_damage(damage_global_position: Vector2, damage_amount: int):
	var damage_label := DAMAGE_LABEL.instantiate() as DamageLabelIndicator
	add_child(damage_label)
	damage_label.global_position = damage_global_position
	damage_label.set_damage(damage_amount)
	
	
