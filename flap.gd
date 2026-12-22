extends CharacterBody2D

@export var gravity : float = 900.0
@export var jump : float = -350.0
@export var max_fall_vel : float = 600.0

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D

var is_dead: bool = false

func _physics_process(delta: float) -> void:
	velocity.y += gravity * delta
	velocity.y = min(velocity.y, max_fall_vel)
		
	if Input.is_action_just_pressed("jump"):
		velocity.y = jump
		anim.play("Flap")
	
	var target_rotation = clamp(velocity.y * 0.0015, -0.5, 0.8)
	rotation = lerp(rotation, target_rotation, 10.0 * delta)
	move_and_slide()

	# DEATH ON COLLISION: Prüft Berührung mit Bäumen oder Boden
	if get_slide_collision_count() > 0:
		die()

func die() -> void:
	if is_dead:
		return
	is_dead = true
	
	# Kurze Pause (0.8 Sekunden), dann Szene neu starten
	await get_tree().create_timer(0.1).timeout
	get_tree().reload_current_scene()
