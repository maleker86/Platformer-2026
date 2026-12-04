extends CharacterBody2D

const SPEED : int = 300
const JUMP_VELOCITY : int = -450
@onready var ladder_detector: RayCast2D = $Ladder_Detector
@onready var ladder_detector_2: Area2D = $Ladder_Detector2

var _on_ladder : bool = false

func _physics_process(delta: float) -> void:
	
	movement(delta)
	
	if _is_on_ladder():
		_on_ladder = true
	
	$LadderState.text = "Is On Ladder" + str(_on_ladder)
	
	move_and_slide()
	
func _is_on_ladder() -> bool: 
	if ladder_detector.is_colliding():
		return true
	return false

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
	



func _on_ladder_detector_2_area_entered(area: Area2D) -> void:
	print("Yeah")
	pass # Replace with function body.


func _on_ladder_detector_2_area_exited(area: Area2D) -> void:
	print("Nah")
	pass # Replace with function body.
