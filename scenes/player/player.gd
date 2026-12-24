class_name Player
extends CharacterBody2D

@onready var animation_player: AnimationPlayer = $AnimationPlayer

@export var speed = 5000


func _physics_process(delta: float) -> void:
	var direction := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = direction * speed * delta
	if direction.x != 0 or direction.y != 0:
		animation_player.play("walk")
	else:
		animation_player.play("idle")
	move_and_slide()
