extends Node
class_name Main

@export var Blank : Shell
@export var ShotPool : Array[Shell]
@export var TransformList : Array[Node3D]

var Chamber : Array[Shell]

enum Phase {
	ROLL_SHOTS,
	REROLL,
	INSERT_SHELLS,
	PLAYER_TURN,
	OPPONENT_TURN,
}

var CurrentPhase : Phase = Phase.ROLL_SHOTS
var PhaseTimer : int = 0

var DescText : String = ""

@export var Camera : Camera3D
@export var DescLabel : Label
@export var Lift : MovingProp
@export var Gun : MovingProp
@export var Trapdoor : MovingProp

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	reroll()
	Gun.move_to(TransformList[2])
	Lift.move_to(TransformList[0])
	Trapdoor.move_to(TransformList[6])
	pass # Replace with function body.

func reroll() -> void:
	for shot in Lift.get_children():
		shot.queue_free()
	
	Chamber.clear()
	for i in range(6):
		Chamber.append(ShotPool.pick_random())
	
	for i in range(1):
		var random_slot_pick : int = randi_range(0,5)
		Chamber[random_slot_pick] = Blank
	
	for i in range(6):
		var shot : PackedScene = load("res://viewshell.tscn")
		var newshot : ViewShell = shot.instantiate()
		newshot.MyVariant = Chamber[i]
		newshot.position += Vector3(-.5 + i*.2,0,0)
		Lift.add_child(newshot)

func handle_selection() -> void:
	var mouse_pos : Vector2 = get_viewport().get_mouse_position()
	var space_state : PhysicsDirectSpaceState3D = Camera.get_world_3d().direct_space_state
	var origin : Vector3 = Camera.project_ray_origin(mouse_pos)
	var query : PhysicsRayQueryParameters3D = PhysicsRayQueryParameters3D.create( origin, origin + Camera.project_ray_normal(mouse_pos) * 100.0 )
	var result : Dictionary = space_state.intersect_ray(query)
	
	if result and result["collider"] is Selectible:
		var selected : Selectible = result["collider"]
		if selected.Active:
			selected.Selected = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	handle_selection()
	if DescText == "":
		DescLabel.visible = false
	else:
		DescLabel.visible = true
	
	DescLabel.text = DescText
	DescText = ""
	
	match CurrentPhase:
		Phase.ROLL_SHOTS:
			
			if Input.is_action_just_pressed("Click"):
				CurrentPhase = Phase.INSERT_SHELLS
				PhaseTimer = 0
		Phase.REROLL:
			if Lift.Finish:
				reroll()
				CurrentPhase = Phase.ROLL_SHOTS
				PhaseTimer = 0
				Lift.move_to(TransformList[0])
		
		Phase.INSERT_SHELLS:
			
			if PhaseTimer == 1:
				Trapdoor.move_to(TransformList[7])
				
				for shot : ViewShell in Lift.get_children():
					shot.MySelectible.Active = false
				
			if PhaseTimer == 30:
				Lift.move_to(TransformList[5])
				Lift.Speed = .025
				
			if PhaseTimer == 60:
				Gun.move_to(TransformList[3])
				
			if PhaseTimer > 60:
				DescText = "I insert the shots\nin an unknown order.".substr(0,(PhaseTimer-60)/2)
			if PhaseTimer == 240:
				for shot in Lift.get_children():
					shot.queue_free()
				
				Lift.Speed = .01
				Lift.move_to(TransformList[1])
				Chamber.shuffle()

			
			if PhaseTimer == 280:
				Trapdoor.move_to(TransformList[6])
			if PhaseTimer == 300:
				Gun.move_to(TransformList[4])
				(Gun.find_child("StaticBody3D") as Selectible).Active = true
				CurrentPhase = Phase.PLAYER_TURN
				
			
	PhaseTimer += 1
	pass
