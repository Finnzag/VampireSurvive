class_name Weapon
extends Sprite2D

@onready var animation_player: AnimationPlayer = $AnimationPlayer

func shoot():
	animation_player.play("shoot")
	animation_player.play("flash")
