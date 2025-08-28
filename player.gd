extends CharacterBody2D

# --- Movement Variables ---
@export var walk_speed = 150.0
@export var run_speed = 300.0

# --- Jump and Gravity Variables ---
@export var jump_velocity = -450.0
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

@onready var animated_sprite = $AnimatedSprite2D


func _physics_process(delta):
	# --- Gravity ---
	if not is_on_floor():
		velocity.y += gravity * delta

	# --- Jumping ---
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity

	# --- Running ---
	var current_speed = walk_speed
	if Input.is_action_pressed("run") and is_on_floor(): # Can only run on floor
		current_speed = run_speed

	# --- Horizontal Movement ---
	var direction = Input.get_axis("move_left", "move_right")
	velocity.x = direction * current_speed

	# --- Animations ---
	# The updated function now handles all animation states.
	update_animation()

	# --- Final Movement ---
	move_and_slide()


func update_animation():
	# This function now handles all animation logic.

	# 1. Check for jumping first, as it has the highest priority.
	if not is_on_floor():
		animated_sprite.play("jump")
		return # Stop here so no other animation plays

	# 2. Check for walking or running.
	if velocity.x != 0:
		# Flip the sprite to face the correct direction.
		animated_sprite.flip_h = velocity.x < 0

		# Check if we should play the 'run' or 'walk' animation.
		if Input.is_action_pressed("run"):
			animated_sprite.play("run")
		else:
			animated_sprite.play("walk")
	else:
		# 3. If not moving and not jumping, play the idle animation.
		animated_sprite.play("idle")
