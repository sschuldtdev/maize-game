extends CharacterBody2D

var moveSpeed = 250

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta: float):
	var input_direction = Input.get_vector("left","right","up","down")
	velocity = input_direction * moveSpeed
	
	move_and_slide()
	
	
