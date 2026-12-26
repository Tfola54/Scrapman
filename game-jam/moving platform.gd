extends RigidBody3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
var time:float 
var targetpos = 0
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var movement := 0.16
	time += delta
	if time <= 3:
		targetpos = time+movement
		global_position = Vector3(targetpos,-6.,8)
	if time >= 3 and time <= 6:
		targetpos = time
		global_position = Vector3(targetpos,-6.,8)
