class_name Player
extends CharacterBody2D

signal weapon_fired(bullet_global_position: Vector2, bullet_global_rotation: float, bullet_damage: int)

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var weapon_pivot: Node2D = $WeaponPivot
@onready var body_sprite: Sprite2D = $BodySprite
@onready var weapon_pistol: Sprite2D = $WeaponPivot/Weapon
@onready var shot_timer: Timer = $ShotTimer
@onready var muzzel: Node2D = $WeaponPivot/Weapon/Muzzel

@export var speed := 5000
@export var fire_rate := 2.0
@export var damage_min := 3
@export var damage_max := 5

func _ready() -> void:
	shot_timer.start(1.0 / fire_rate)


func _physics_process(delta: float) -> void:
	var direction := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = direction * speed * delta
	move_and_slide()
	
	if direction.x != 0 or direction.y != 0:
		animation_player.play("walk")
	else:
		animation_player.play("idle")
	
	aim_at(get_global_mouse_position())


func aim_at(target:Vector2):
	var weapon_direction := weapon_pivot.global_position.direction_to(target)
	weapon_pivot.rotation = weapon_direction.angle()
	if target.x < global_position.x:
		weapon_pivot.scale.y = -1
		body_sprite.flip_h = true
	else:
		weapon_pivot.scale.y = 1
		body_sprite.flip_h = false

func fire_weapon():
	weapon_pistol.shoot()
	var damage := randi_range(damage_min, damage_max)
	weapon_fired.emit(muzzel.global_position, muzzel.global_rotation, damage)
	
	
