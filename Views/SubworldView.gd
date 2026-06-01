class_name SubworldView
extends Node2D

# --- exports ---
@export var is_overworld : bool = false
@export var outline_width : float = 2
@export_color_no_alpha var outline_color := Color.BEIGE

@export_subgroup("Resources")
@export var subworld_inspector_profile : PackedScene
@export var obj_view : PackedScene

@export_subgroup("Node Linkers")
@export var ground_tilemap : TileMap
@export var mouse_hitbox : Button
@export var object_holder : Node2D
@export var settings_button : Button

# --- public variables ---
var subworld_res

# --- private variables ---
var _is_drawing_ground := false
var _is_erasing_ground := false

# --- overrides ---
func _ready() -> void:
	mouse_hitbox.gui_input.connect(_on_mouse_hitbox_gui_input)
	settings_button.pressed.connect(_on_settings_button_pressed)
	mouse_hitbox.mouse_filter = Control.MOUSE_FILTER_PASS

func _draw():
	if subworld_res == null: return
	
	var offset := Vector2.ONE * outline_width * 0.5
	var topleft := Vector2(0, 16 - subworld_res.boundaryTop) - offset
	var botright := Vector2(subworld_res.boundaryRight, 16) + offset
	var arr : PackedVector2Array = [
		topleft, Vector2(topleft.x, botright.y), botright, Vector2(botright.x, topleft.y), topleft
	]
	
	draw_polyline(arr, outline_color, outline_width)

# --- public methods ---
func update() -> void:
	# clear old objects
	for child in object_holder.get_children():
		object_holder.remove_child(child)
		child.queue_free()

	# update ground
	ground_tilemap.clear()
	for ground in subworld_res.grounds:
		ground_tilemap.set_cell(0, Vector2i(ground.x, -ground.y), 0, Vector2i(0, 0))
	
	if is_overworld:
		# start ground
		for x in range(7): for y in range(Global.main_editor.level.startY):
			ground_tilemap.set_cell(0, Vector2i(x, -y), 0, Vector2i(0, 0))
		
		# end ground
		var offset := Vector2i(Global.main_editor.level.goalX / 10, Global.main_editor.level.goalY)
		for x in range(offset.x, offset.x + 10): for y in range(offset.y):
			ground_tilemap.set_cell(0, Vector2i(x, -y), 0, Vector2i(0, 0))
	
	# interacting with the sublevel
	mouse_hitbox.position = Vector2i(0, 16 - subworld_res.boundaryTop)
	mouse_hitbox.size = Vector2i(subworld_res.boundaryRight, subworld_res.boundaryTop)
	
	settings_button.position = Vector2(8, 24 - subworld_res.boundaryTop)
	settings_button.text = "Overworld Settings" if is_overworld else "Subworld Settings"
	
	for obj_res in subworld_res.objects:
		var obj_inst : ObjView = obj_view.instantiate()
		obj_inst.obj_res = obj_res
		object_holder.add_child(obj_inst)
	
	queue_redraw()

# --- private methods ---
func _on_settings_button_pressed() -> void:
	Global.deselect_object()
	Global.inspector.set_target(subworld_res, subworld_inspector_profile.instantiate())

func _on_mouse_hitbox_gui_input(event: InputEvent) -> void:
	if subworld_res == null: return
	
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if Global.active_tool == Global.ToolMode.PLACE_GROUND:
				_is_drawing_ground = event.pressed
				_is_erasing_ground = false
				if event.pressed:
					_draw_ground_at_mouse()
				
				
				
			elif Global.active_tool == Global.ToolMode.ERASE_GROUND:
				_is_erasing_ground = event.pressed
				_is_drawing_ground = false
				if event.pressed:
					_erase_ground_at_mouse()
				
			elif Global.active_tool == Global.ToolMode.PLACE_OBJECT:
				_is_drawing_ground = false
				_is_erasing_ground = false
				if event.pressed:
					_place_object_at_mouse()
				
			elif Global.active_tool == Global.ToolMode.ERASE_OBJECT:
				_is_drawing_ground = false
				_is_erasing_ground = false

			elif Global.active_tool == Global.ToolMode.SELECT:
				_is_drawing_ground = false
				_is_erasing_ground = false
				if event.pressed:
					Global.deselect_object()


	elif event is InputEventMouseMotion:
		if _is_drawing_ground and Global.active_tool == Global.ToolMode.PLACE_GROUND:
			_draw_ground_at_mouse()
			
		elif _is_erasing_ground and Global.active_tool == Global.ToolMode.ERASE_GROUND:
			_erase_ground_at_mouse()
			

func _draw_ground_at_mouse() -> void:
	var local_mouse = get_local_mouse_position()
	var tile_x = int(floor(local_mouse.x / 16.0))
	var tile_y = int(floor(-local_mouse.y / 16.0))
	
	if tile_x < 0 or tile_x >= subworld_res.boundaryRight: return
	if tile_y < 0 or tile_y >= subworld_res.boundaryTop: return
	
	# Check if already exists
	for g in subworld_res.grounds:
		if g.x == tile_x and g.y == tile_y:
			return
			
	var ground_res = GroundResource.new()
	ground_res.x = tile_x
	ground_res.y = tile_y
	ground_res.id = 0
	ground_res.backgroundId = 0
	
	subworld_res.grounds.append(ground_res)
	ground_tilemap.set_cell(0, Vector2i(tile_x, -tile_y), 0, Vector2i(0, 0))

func _erase_ground_at_mouse() -> void:
	var local_mouse = get_local_mouse_position()
	var tile_x = int(floor(local_mouse.x / 16.0))
	var tile_y = int(floor(-local_mouse.y / 16.0))
	
	for g in subworld_res.grounds:
		if g.x == tile_x and g.y == tile_y:
			subworld_res.grounds.erase(g)
			ground_tilemap.set_cell(0, Vector2i(tile_x, -tile_y), -1)
			break

func _place_object_at_mouse() -> void:
	var local_mouse = get_local_mouse_position()
	var x_val = int(local_mouse.x * 10)
	var y_val = int(-local_mouse.y * 10)
	
	if Global.grid_snap:
		x_val = int(floor(local_mouse.x / 16.0)) * 160 + 80
		y_val = int(floor(-local_mouse.y / 16.0)) * 160 + 80
		
	var obj_res = ObjResource.new()
	obj_res.x = x_val
	obj_res.y = y_val
	obj_res.id = Global.selected_object_id
	obj_res.width = 1
	obj_res.height = 1
	obj_res.flag = 0
	obj_res.cflag = 0
	obj_res.ex = 0
	obj_res.cid = 0xFFFF
	obj_res.lid = 0
	obj_res.sid = 0
	
	subworld_res.objects.append(obj_res)
	
	var obj_inst : ObjView = obj_view.instantiate()
	obj_inst.obj_res = obj_res
	object_holder.add_child(obj_inst)
	
	# Select the newly placed object
	obj_inst.select()
