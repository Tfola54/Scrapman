extends StaticBody3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
var elapsed:float = 0
var targetpos:float = 0
var speed:float = 1
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	targetpos = elapsed*speed
	if elapsed <= 3:
		elapsed += delta
		global_position = Vector3(targetpos, -6, 8)
	elif elapsed <= 6:
		elapsed -= delta
		global_position = Vector3(targetpos, -6, 8)
	else:
		elapsed = 0
