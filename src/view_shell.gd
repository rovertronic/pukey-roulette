extends Node3D
class_name ViewShell

@export var MyVariant : Shell
@export var ShotMesh : MeshInstance3D
@export var MySelectible : Selectible
@export var MyText : Label3D

var MyMain : Main

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	MyMain = get_tree().current_scene
	
	if MyVariant.Empty:
		var new_mat : StandardMaterial3D = StandardMaterial3D.new()
		new_mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		
		ShotMesh.set_surface_override_material(0, new_mat)
	else:
		var new_mat : StandardMaterial3D = StandardMaterial3D.new()
		new_mat.albedo_color = MyVariant.Col
		
		ShotMesh.set_surface_override_material(0, new_mat)
	
	MyText.text = str(MyVariant.ABV)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if MySelectible.Selected:
		MyMain.DescText = MyVariant.Text
	pass
