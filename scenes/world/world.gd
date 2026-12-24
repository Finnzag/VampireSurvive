class_name World
extends Node2D

const BULLET_SCENE = preload("res://scenes/bullet/bullet.tscn")

func _on_player_weapon_fired(bullet_global_position: Vector2, bullet_global_rotation: float) -> void:
	var bullet := BULLET_SCENE.instantiate()
	add_child(bullet)
	bullet.global_position = bullet_global_position
	bullet.global_rotation = bullet_global_rotation
	
