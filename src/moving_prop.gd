extends Node3D
class_name MovingProp

var Start : Transform3D
var Target : Transform3D
var Delta : float
var Active : bool = false
var Finish : bool = false
var Speed : float = .05

func move_to(node : Node3D) -> void:
	Finish = false
	Active = true
	Target = node.global_transform
	Start = global_transform
	Delta = 0.0

func reset() -> void:
	Active = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if Active:
		Delta += Speed
	
	if Delta >= 1.0:
		Delta = 1.0
		Active = false
		Finish = true
		
	global_transform = Start.interpolate_with(Target,Delta)
	pass
