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
@export var bg_colrect : ColorRect

# --- public variables ---
var subworld_res

# --- overrides ---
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
	# update ground
	ground_tilemap.clear()
	for ground in subworld_res.grounds:
		ground_tilemap.set_cell(0, Vector2i(ground.x, -ground.y), 0, Vector2(0, 0))
	
	if is_overworld:
		# start ground
		for x in range(7): for y in range(Global.main_editor.level.startY):
			ground_tilemap.set_cell(0, Vector2i(x, -y), 0, Vector2(0, 0))
		
		# end ground
		var offset := Vector2i(Global.main_editor.level.goalX / 10, Global.main_editor.level.goalY)
		for x in range(offset.x, offset.x + 10): for y in range(offset.y):
			ground_tilemap.set_cell(0, Vector2i(x, -y), 0, Vector2(0, 0))
	
	# interacting with the sublevel
	mouse_hitbox.position = Vector2i(0, 16 - subworld_res.boundaryTop)
	mouse_hitbox.size = Vector2i(subworld_res.boundaryRight, subworld_res.boundaryTop)
	
	for obj_res in subworld_res.objects:
		var obj_inst : ObjView = obj_view.instantiate()
		obj_inst.obj_res = obj_res
		object_holder.add_child(obj_inst)
	
	queue_redraw()

# --- private methods ---
func _on_mouse_hitbox_pressed():
	Global.inspector.set_target(subworld_res, subworld_inspector_profile.instantiate())
