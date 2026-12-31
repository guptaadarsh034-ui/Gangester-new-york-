extends Node
const TRAFFIC=preload("res://scripts/traffic_car.gd")
const POLICE=preload("res://scripts/police_unit.gd")
const MAP=preload("res://scripts/minimap.gd")
var player: CharacterBody3D
var heat:=0.0
var wanted_level:=0
var police:Array[Node3D]=[]
var label:Label
var dispatch_timer:=0.0
func _ready() -> void: call_deferred("_setup")
func _setup() -> void:
	await get_tree().process_frame
	var scene=get_tree().current_scene
	player=scene.get_node_or_null("Player")
	if not is_instance_valid(player): return
	var palette=[Color(0.72,0.18,0.12),Color(0.12,0.38,0.72),Color(0.72,0.62,0.18),Color(0.22,0.48,0.32)]
	for i in range(6):
		var car=CharacterBody3D.new(); car.set_script(TRAFFIC)
		car.call("configure",-3.2 if i%2==0 else 3.2,-48.0+i*18.0,6.0+(i%3),1.0 if i%2==0 else -1.0,palette[i%4])
		scene.add_child(car)
	var layer=CanvasLayer.new(); add_child(layer)
	var map=Control.new(); map.set_anchors_and_offsets_preset(Control.PRESET_TOP_RIGHT)
	map.position=Vector2(-176,18); map.set_script(MAP); map.set("tracked_node",player); layer.add_child(map)
	label=Label.new(); label.position=Vector2(24,116); label.add_theme_font_size_override("font_size",20)
	label.add_theme_color_override("font_color",Color(1,0.82,0.25)); layer.add_child(label)
func report_crime(amount:float=18.0) -> void:
	heat=clampf(heat+amount,0,100); _refresh_level()
	if wanted_level>0 and dispatch_timer<=0: _dispatch(); dispatch_timer=8
func _process(delta:float) -> void:
	dispatch_timer=maxf(0,dispatch_timer-delta)
	if heat>0: heat=maxf(0,heat-delta*0.45); _refresh_level()
	if is_instance_valid(label): label.text="HEAT  "+"★".repeat(wanted_level)+"☆".repeat(5-wanted_level)
func _refresh_level() -> void:
	var next=clampi(int(ceil(heat/20.0)),0,5)
	if next>wanted_level and next>=2 and dispatch_timer<=0: _dispatch(); dispatch_timer=8
	wanted_level=next
	if wanted_level==0:
		for unit in police:
			if is_instance_valid(unit): unit.queue_free()
		police.clear()
func _dispatch() -> void:
	if not is_instance_valid(player): return
	var unit=CharacterBody3D.new(); unit.set_script(POLICE); unit.set("target",player)
	var a=randf_range(0,TAU); unit.position=player.global_position+Vector3(cos(a),0,sin(a))*22
	get_tree().current_scene.add_child(unit); police.append(unit)
	while police.size()>mini(5,wanted_level+1):
		var old=police.pop_front()
		if is_instance_valid(old): old.queue_free()
