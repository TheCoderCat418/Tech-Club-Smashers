extends CharacterBody2D


const SPEED = 30.0
const JUMP_VELOCITY = -400.0
const MAXSPEED = 500.0
const friction = 0.1
const airfriction = 0.02
func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		velocity.x += -(velocity.x * airfriction)
	else:
		velocity.x += -(velocity.x * friction)

	# Handle jump.
	if Input.is_action_just_pressed("ui_jump_1") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left_1", "ui_right_1")
	
	if direction:
		velocity.x += direction * SPEED
		if velocity.x > MAXSPEED:
			velocity.x = MAXSPEED
	else:
		velocity.x += direction * SPEED * -1 #move_toward(velocity.x, 0, SPEED)
		if velocity.x < -MAXSPEED:
			velocity.x = -MAXSPEED
	
	move_and_slide()
