class_name Enemy
extends CharacterBody2D

@onready var timer: Timer = $Timer
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var enemy_sprite: Sprite2D = $EnemySprite

@export var player: Player = null
@export var speed: float = 300.0


func _ready() -> void:
	timer.start(randf_range(0.1, 0.6))

func _physics_process(delta: float) -> void:
	if player != null and animation_player.is_playing():
		var direction := position.direction_to(player.position)
		velocity = direction * speed * delta
	
	if player.global_position.x < global_position.x:
		enemy_sprite.flip_h = true
	else:
		enemy_sprite.flip_h = false
	move_and_slide()


func _on_timer_timeout() -> void:
	animation_player.play("walk")
