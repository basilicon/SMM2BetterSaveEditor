class_name ObjView
extends Node2D

# --- exports ---
@export_subgroup("Node Linkers")
@export var texture_rect : TextureRect

# --- public variables ---
var obj_res

# --- constants ---
const OBJ_SPRITE_FOLDER = "res://assets/sprites/"

# --- overrides ---
func _ready():
	if obj_res != null:
		update()

# --- public methods ---
func update():
	position = Vector2(obj_res.x, -obj_res.y) / 10 + Vector2(-8, 24)
	
	var sprite_image = load(OBJ_SPRITE_FOLDER + "%s.png" % obj_res.id)
	if sprite_image != null and sprite_image is Texture2D:
		texture_rect.texture = sprite_image
	# texture_rect.size = Vector2(obj_res.width, obj_res.height) * 16
	
