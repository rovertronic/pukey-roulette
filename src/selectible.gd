extends StaticBody3D
class_name Selectible

var Home : Vector3
var Selected : bool = false
var Parent : Node3D
var Delta : float

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Parent = get_parent_node_3d()
	Home = get_parent_node_3d().position
	Delta = 0.0
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if Selected:
		Delta = clamp(Delta + .15, 0.0, 1.0)
	else:
		Delta = clamp(Delta - .15, 0.0, 1.0)
		
	Parent.position.y = Home.y + .075 * Delta
	position.y = -.075 * Delta
		
	Selected = false
	pass
