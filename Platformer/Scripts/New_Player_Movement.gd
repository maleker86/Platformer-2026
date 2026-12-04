extends CharacterBody2D

const SPEED : int = 300
const JUMP_VELOCITY : int = -450
@onready var ladder_detector: RayCast2D = $Ladder_Detector

var _on_ladder : bool = false

func _physics_process(delta: float) -> void:
	
	movement(delta)
	
	if _is_on_ladder():
		_on_ladder = true
	
	$LadderState.text = "Is On Ladder" + str(_on_ladder)
	
	move_and_slide()
	
func _is_on_ladder() -> bool: 
	if not ladder_detector.is_colliding():
		return false
	return true

func movement(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	pass
	
