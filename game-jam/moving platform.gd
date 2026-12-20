extends RigidBody3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Time.get_ticks_msec() <= 3000:
		const movement := 0.001
		var targetpos = Time.get_ticks_msec()*movement
		global_position = Vector3(targetpos,-6.,8)
	else:
		const movement := -0.001
		var targetpos = Time.get_ticks_msec()*movement
		global_position = Vector3(targetpos,-6.,8)
