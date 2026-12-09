@tool
class_name LevelBounds extends Node2D

@export_range(640,10000,32,"suffix:px") var width : int =640 : set = _on_width_changed
@export_range(360,10000,32,"suffix:px") var height : int =360 : set = _on_height_changed

func _ready() -> void:
	
	z_index = 256
	
	if Engine.is_editor_hint():
		return
	
	var _camera :Camera2D = null
	
	while  not _camera:
		await  get_tree().process_frame
		_camera = get_viewport().get_camera_2d()
	
	_camera.limit_left = int(global_position.x)
	_camera.limit_top = int(global_position.y)
	_camera.limit_right = int(global_position.x) + width
	_camera.limit_bottom = int(global_position.y) + height
	pass

func _draw() -> void:
	if Engine.is_editor_hint():
		#desenhar as bordas
		var r : Rect2 = Rect2(Vector2.ZERO,Vector2(width,height))
		draw_rect(r,Color(0.0, 1.0,0.5,0.5),false,3)
		draw_rect(r,Color(0.0, 1.0,0.5),false,1)
	pass

func _on_width_changed(_new_width: int) -> void:
	width = _new_width
	queue_redraw()
	pass

func _on_height_changed(_new_height: int) -> void:
	height = _new_height
	queue_redraw()
	pass


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		body.rotation = 0.0
	pass # Replace with function body.
