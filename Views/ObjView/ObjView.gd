class_name ObjView
extends Node2D

# --- exports ---
@export_subgroup("Node Linkers")
@export var texture_rect : NinePatchRect
@export var hitbox : Button

# --- public variables ---
var obj_res

# --- private variables ---
var _is_selected := false
var _is_dragging := false
var _drag_offset := Vector2.ZERO
var _textures := {}

# --- constants ---
const OBJ_SPRITE_FOLDER = "res://assets/sprites/"

# --- overrides ---
func _ready():
	hitbox.gui_input.connect(_on_hitbox_gui_input)
	Global.object_selected.connect(_on_global_object_selected)
	Global.object_deselected.connect(_on_global_object_deselected)
	hitbox.mouse_filter = Control.MOUSE_FILTER_PASS
	if obj_res != null:
		update()

func _draw() -> void:
	# 1. Custom sprite drawing for tiling objects
	var id = obj_res.id if obj_res != null else -1
	if id == 9:
		# Draw pipe
		var head_tex = _textures.get("head")
		var shaft_tex = _textures.get("shaft")
		if head_tex and shaft_tex:
			var w_blocks = max(1, obj_res.width)
			var h_blocks = max(1, obj_res.height)
			var pipe_rot = obj_res.flag & 0x60
			
			if pipe_rot == 0x40: # Up (extends down, head is at the top)
				# Draw head at top (y = -h_blocks)
				draw_texture_rect(head_tex, Rect2(0, -h_blocks * 16, 32, 16), false)
				# Draw shaft below it
				for y in range(1, h_blocks):
					draw_texture_rect(shaft_tex, Rect2(0, -h_blocks * 16 + y * 16, 32, 16), false)
					
			elif pipe_rot == 0x60: # Down (extends up, head is at the bottom)
				# Draw head at bottom (y = -1)
				draw_texture_rect(head_tex, Rect2(0, -16, 32, 16), false)
				# Draw shaft above it
				for y in range(0, h_blocks - 1):
					draw_texture_rect(shaft_tex, Rect2(0, -h_blocks * 16 + y * 16, 32, 16), false)
					
			elif pipe_rot == 0x20: # Left (extends right, head is on the left)
				# Draw head at left (x = 0)
				draw_texture_rect(head_tex, Rect2(0, -32, 16, 32), false)
				# Draw shaft to the right of it
				for x in range(1, w_blocks):
					draw_texture_rect(shaft_tex, Rect2(x * 16, -32, 16, 32), false)
					
			elif pipe_rot == 0x00: # Right (extends left, head is on the right)
				# Draw head at right (x = w_blocks - 1)
				draw_texture_rect(head_tex, Rect2((w_blocks - 1) * 16, -32, 16, 32), false)
				# Draw shaft to the left of it
				for x in range(0, w_blocks - 1):
					draw_texture_rect(shaft_tex, Rect2(x * 16, -32, 16, 32), false)
					
	elif id == 13:
		# Draw blaster
		var head_tex = _textures.get("head")
		var shaft_tex = _textures.get("shaft")
		if head_tex and shaft_tex:
			var h_blocks = max(1, obj_res.height)
			if h_blocks == 1:
				# Just draw the top half of head
				draw_texture_rect_region(head_tex, Rect2(0, -16, 16, 16), Rect2(0, 0, 16, 16))
			else:
				# Draw head_tex (16x32) at the top
				draw_texture_rect(head_tex, Rect2(0, -h_blocks * 16, 16, 32), false)
				# Draw shaft below it (each is 16x16)
				for y in range(2, h_blocks):
					draw_texture_rect(shaft_tex, Rect2(0, -h_blocks * 16 + y * 16, 16, 16), false)
					
	elif id in [17, 43, 53, 63, 64]:
		# Simple 2D tiling (Bridge, Spikes, ConveyorBelt, IceBlock, Vine)
		var tile_tex = _textures.get("tile")
		if tile_tex:
			var w_blocks = max(1, obj_res.width)
			var h_blocks = max(1, obj_res.height)
			for x in range(w_blocks):
				for y in range(h_blocks):
					draw_texture_rect(tile_tex, Rect2(x * 16, -h_blocks * 16 + y * 16, 16, 16), false)
					
	elif id == 87:
		# Shallow slope
		var tile_tex = _textures.get("tile")
		if tile_tex:
			var w_blocks = max(1, obj_res.width)
			var h_blocks = max(1, obj_res.height)
			var is_left = (obj_res.flag & 0x60) != 0
			var num_segments = int(ceil(w_blocks / 2.0))
			
			var src_top = Rect2(0, 0, 32, 16)
			var src_bottom = Rect2(0, 16, 32, 16)
			
			for k in range(num_segments):
				var y_top = k if not is_left else (num_segments - 1 - k)
				var x_pos = k * 32
				var draw_width = min(32, (w_blocks - k * 2) * 16)
				if draw_width <= 0: continue
				
				var src_top_clipped = Rect2(0, 0, draw_width, 16)
				var src_bottom_clipped = Rect2(0, 16, draw_width, 16)
				
				# Draw slope top
				draw_texture_rect_region(tile_tex, Rect2(x_pos, - (y_top + 1) * 16, draw_width, 16), src_top_clipped)
				# Draw ground below it
				for y_below in range(y_top):
					draw_texture_rect_region(tile_tex, Rect2(x_pos, - (y_below + 1) * 16, draw_width, 16), src_bottom_clipped)
					
	elif id == 88:
		# Steep slope
		var tile_tex = _textures.get("tile")
		if tile_tex:
			var w_blocks = max(1, obj_res.width)
			var h_blocks = max(1, obj_res.height)
			var is_left = (obj_res.flag & 0x60) != 0
			
			var src_top = Rect2(0, 0, 16, 16)
			var src_bottom = Rect2(0, 16, 16, 16)
			
			for x in range(w_blocks):
				var y_top = x if not is_left else (w_blocks - 1 - x)
				var x_pos = x * 16
				
				# Draw slope top
				draw_texture_rect_region(tile_tex, Rect2(x_pos, - (y_top + 1) * 16, 16, 16), src_top)
				# Draw ground below it
				for y_below in range(y_top):
					draw_texture_rect_region(tile_tex, Rect2(x_pos, - (y_below + 1) * 16, 16, 16), src_bottom)
					
	elif id == 94:
		# Conveyor belt sloped (steep slope, transparent background)
		var tile_tex = _textures.get("tile")
		if tile_tex:
			var w_blocks = max(1, obj_res.width)
			var h_blocks = max(1, obj_res.height)
			var is_left = (obj_res.flag & 0x60) != 0
			
			for x in range(w_blocks):
				var y_top = x if not is_left else (w_blocks - 1 - x)
				var x_pos = x * 16
				draw_texture_rect(tile_tex, Rect2(x_pos, - (y_top + 2) * 16, 16, 32), false)

	# 2. Draw selection outline
	if _is_selected:
		var w_blocks = max(1, obj_res.width) if obj_res != null else 1
		var h_blocks = max(1, obj_res.height) if obj_res != null else 1
		var size = Vector2(w_blocks, h_blocks) * 16
		var rect = Rect2(Vector2(0, -size.y), size)
		
		# Draw outline with neon orange glow
		draw_rect(rect, Color(1.0, 0.5, 0.0, 0.8), false, 2.0)
		draw_rect(rect, Color(1.0, 0.5, 0.0, 0.2), true)

# --- public methods ---
func update():
	position = Vector2(obj_res.x, -obj_res.y) / 10 + Vector2(-8, 24)
	
	var is_custom_draw = false
	var tiling_ids = [9, 13, 17, 43, 53, 63, 64, 87, 88, 94]
	if obj_res.id in tiling_ids:
		is_custom_draw = true
		
	# Toggle visibility of texture_rect
	texture_rect.visible = not is_custom_draw
	_textures.clear()
	
	if is_custom_draw:
		_load_custom_textures()
	else:
		var sprite_image = load(OBJ_SPRITE_FOLDER + "%d.png" % obj_res.id)
		if sprite_image != null and sprite_image is Texture2D:
			texture_rect.texture = sprite_image
			
		# Handle 9-slice styling for semisolids
		if obj_res.id == 16 or obj_res.id == 71:
			texture_rect.patch_margin_left = 16
			texture_rect.patch_margin_right = 16
			texture_rect.patch_margin_top = 16
			texture_rect.patch_margin_bottom = 16
			texture_rect.axis_stretch_horizontal = NinePatchRect.AXIS_STRETCH_MODE_TILE
			texture_rect.axis_stretch_vertical = NinePatchRect.AXIS_STRETCH_MODE_TILE
		else:
			texture_rect.patch_margin_left = 0
			texture_rect.patch_margin_right = 0
			texture_rect.patch_margin_top = 0
			texture_rect.patch_margin_bottom = 0
		
	var w_blocks = max(1, obj_res.width)
	var h_blocks = max(1, obj_res.height)
	var size = Vector2(w_blocks, h_blocks) * 16
	
	texture_rect.size = size
	texture_rect.position = Vector2(0, -size.y)
	
	hitbox.size = size
	hitbox.position = Vector2(0, -size.y)
	
	queue_redraw()

func _load_custom_textures():
	var id = obj_res.id
	if id == 9:
		# Pipe color mapping: Green (0/default), Red (1), Blue (2), Yellow (3)
		var prefix = "9"
		var color_val = obj_res.flag & 0x3
		if color_val == 1:
			prefix = "9R"
		elif color_val == 2:
			prefix = "9U"
		elif color_val == 3:
			prefix = "9P"
			
		var pipe_rot = obj_res.flag & 0x60
		var head_suffix = ""
		var shaft_suffix = ""
		
		if pipe_rot == 0x00: # Right
			head_suffix = "C"
			shaft_suffix = "E"
		elif pipe_rot == 0x20: # Left
			head_suffix = "B"
			shaft_suffix = "E"
		elif pipe_rot == 0x40: # Up
			head_suffix = ""
			shaft_suffix = "D"
		elif pipe_rot == 0x60: # Down
			head_suffix = "A"
			shaft_suffix = "D"
			
		var head_path = OBJ_SPRITE_FOLDER + prefix + head_suffix + ".png"
		var shaft_path = OBJ_SPRITE_FOLDER + prefix + shaft_suffix + ".png"
		
		var head_tex = load(head_path)
		if head_tex: _textures["head"] = head_tex
		var shaft_tex = load(shaft_path)
		if shaft_tex: _textures["shaft"] = shaft_tex
		
	elif id == 13:
		# Blaster color mapping: Black/Gray (0/default), Red (AltForm22 flag & 0x4)
		var is_red = (obj_res.flag & 0x4) != 0
		var head_name = "13B" if is_red else "13"
		var shaft_name = "13C" if is_red else "13A"
		
		var head_tex = load(OBJ_SPRITE_FOLDER + head_name + ".png")
		if head_tex: _textures["head"] = head_tex
		var shaft_tex = load(OBJ_SPRITE_FOLDER + shaft_name + ".png")
		if shaft_tex: _textures["shaft"] = shaft_tex
		
	elif id in [17, 43, 53, 63, 64]:
		var tile_tex = load(OBJ_SPRITE_FOLDER + "%d.png" % id)
		if tile_tex: _textures["tile"] = tile_tex
		
	elif id == 87:
		var is_left = (obj_res.flag & 0x60) != 0
		var name = "87A" if is_left else "87"
		var tile_tex = load(OBJ_SPRITE_FOLDER + name + ".png")
		if tile_tex: _textures["tile"] = tile_tex
		
	elif id == 88:
		var is_left = (obj_res.flag & 0x60) != 0
		var name = "88A" if is_left else "88"
		var tile_tex = load(OBJ_SPRITE_FOLDER + name + ".png")
		if tile_tex: _textures["tile"] = tile_tex
		
	elif id == 94:
		var is_left = (obj_res.flag & 0x60) != 0
		var name = "94A" if is_left else "94"
		var tile_tex = load(OBJ_SPRITE_FOLDER + name + ".png")
		if tile_tex: _textures["tile"] = tile_tex

func select():
	Global.select_object(self)
	_is_selected = true
	queue_redraw()
	
	var profile_scene = load("res://Inspector/InspectorProfiles/ObjInspectorProfile.tscn")
	if profile_scene:
		Global.inspector.set_target(obj_res, profile_scene.instantiate())

func deselect():
	_is_selected = false
	queue_redraw()

func delete_self():
	var subworld = get_parent().get_parent()
	if subworld != null and subworld.subworld_res != null:
		subworld.subworld_res.objects.erase(obj_res)
	if Global.selected_obj_view == self:
		Global.select_object(null)
	queue_free()

# --- private methods ---
func _on_hitbox_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if Global.active_tool == Global.ToolMode.SELECT:
				_is_dragging = event.pressed
				if event.pressed:
					_drag_offset = get_global_mouse_position() - global_position
					select()
				else:
					# Refresh inspector values on drag end
					if Global.selected_obj_view == self:
						select()
			elif Global.active_tool == Global.ToolMode.ERASE_OBJECT:
				if event.pressed:
					delete_self()

	elif event is InputEventMouseMotion:
		if _is_dragging and Global.active_tool == Global.ToolMode.SELECT:
			var target_global_pos = get_global_mouse_position() - _drag_offset
			var local_pos = get_parent().to_local(target_global_pos)
			
			if Global.grid_snap:
				var block_x = round(local_pos.x / 16.0)
				var block_y = round(-(local_pos.y - 16.0) / 16.0)
				obj_res.x = int(block_x) * 160 + 80
				obj_res.y = int(block_y) * 160 + 80
			else:
				obj_res.x = int(round((local_pos.x + 8.0) * 10.0))
				obj_res.y = int(round(-(local_pos.y - 24.0) * 10.0))
				
			update()

func _on_global_object_selected(obj_view: Node) -> void:
	if obj_view != self:
		deselect()

func _on_global_object_deselected() -> void:
	deselect()
	
