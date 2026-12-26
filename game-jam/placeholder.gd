extends StaticBody3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
var speed:float = 2
var time:float
var target_change:float = 1
var max_position:float = 3
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	time += delta
	target_change = speed*delta
	if speed*time <= max_position:
		global_position += Vector3(target_change,0 ,0)
	elif speed*time <= max_position*2:
		global_position -= Vector3(target_change,0 ,0)
	else:
		time = 0
	
