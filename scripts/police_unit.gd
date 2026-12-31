extends CharacterBody3D
var target: CharacterBody3D
var cooldown := 0.0
func _ready() -> void:
	var visual=MeshInstance3D.new(); var mesh=CapsuleMesh.new(); mesh.radius=0.42; mesh.height=1.8
	var mat=StandardMaterial3D.new(); mat.albedo_color=Color(0.035,0.12,0.34); mesh.material=mat
	visual.mesh=mesh; visual.position.y=0.9; add_child(visual)
	var col=CollisionShape3D.new(); var shape=CapsuleShape3D.new(); shape.radius=0.4; shape.height=1.8
	col.shape=shape; col.position.y=0.9; add_child(col)
func _physics_process(delta: float) -> void:
	if not is_instance_valid(target) or target.get("in_vehicle")==true: return
	cooldown=maxf(0,cooldown-delta)
	var d=target.global_position-global_position; d.y=0
	if d.length()>2:
		d=d.normalized(); velocity.x=d.x*5.8; velocity.z=d.z*5.8; rotation.y=atan2(-d.x,-d.z)
	else:
		velocity.x=move_toward(velocity.x,0,12*delta); velocity.z=move_toward(velocity.z,0,12*delta)
		if cooldown<=0 and target.has_method("take_damage"): target.take_damage(5); cooldown=1.5
	velocity.y=velocity.y-22*delta if not is_on_floor() else 0; move_and_slide()
