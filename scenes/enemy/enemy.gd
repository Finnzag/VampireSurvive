class_name Enemy
extends CharacterBody2D

signal damage_indicator(damage_global_position: Vector2, damage_amount: int)

@onready var timer: Timer = $Timer
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var enemy_sprite: Sprite2D = $EnemySprite
@onready var current_health: int = max_health
@onready var damage_label_spawn: Node2D = $DamageLabelSpawn


@export var player: Player = null
@export var speed: float = 300.0
@export var max_health: int = 10


enum State {Moving, Hurting, Dying}

var current_state := State.Moving


func _ready() -> void:
	timer.start(randf_range(0.1, 0.6))

func _physics_process(delta: float) -> void:
	if player != null and animation_player.is_playing() and current_state == State.Moving:
		var direction := position.direction_to(player.position)
		velocity = direction * speed * delta
	else:
		velocity = Vector2.ZERO
	
	if player.global_position.x < global_position.x:
		enemy_sprite.flip_h = true
	else:
		enemy_sprite.flip_h = false
	move_and_slide()


func _on_timer_timeout() -> void:
	animation_player.play("walk")


func _on_bullet_detection_area_body_entered(body: Node2D) -> void:
	if body is Bullet:
		var bullet : Bullet = body
		bullet.queue_free()
		animation_player.play("hurt")
		current_state = State.Hurting
		damage_indicator.emit(damage_label_spawn.global_position, bullet.damage)
		current_health = clamp(current_health - bullet.damage, 0, max_health)
		if current_health == 0:
			current_state = State.Dying
			queue_free()

func recover():
	animation_player.play("walk")
	current_state = State.Moving
	
