extends Control
var tracked_node: Node3D
func _ready() -> void: custom_minimum_size=Vector2(154,154); mouse_filter=Control.MOUSE_FILTER_IGNORE
func _process(_delta: float) -> void: queue_redraw()
func _draw() -> void:
	var c=size*0.5
	draw_circle(c,72,Color(0.025,0.045,0.065,0.9))
	draw_arc(c,72,0,TAU,64,Color(0.55,0.72,0.78),2)
	for x in [-42.0,0.0,42.0]: draw_line(c+Vector2(x,-64),c+Vector2(x,64),Color(0.38,0.46,0.5,0.8),5)
	for y in [-42.0,0.0,42.0]: draw_line(c+Vector2(-64,y),c+Vector2(64,y),Color(0.38,0.46,0.5,0.8),5)
	if is_instance_valid(tracked_node):
		var p=tracked_node.global_position
		var marker=c+Vector2(p.x,p.z)*(64.0/85.0)
		draw_circle(marker,5,Color(0.2,0.95,0.65))
