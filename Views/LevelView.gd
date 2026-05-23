class_name LevelView
extends Node2D

# --- exports ---
@export var camera_move_speed : float = 300
@export var weight : float = 10

@export_subgroup("Resources")
@export var profile : PackedScene

@export_subgroup("Node Linkers")
@export var overworld : SubworldView
@export var subworld : SubworldView

# --- private variables ---
var velocity : Vector2

# --- overrides ---
func _process(delta):
	var dir := Vector2(
		Input.get_axis("ui_left", "ui_right"),
		Input.get_axis("ui_up", "ui_down")
	)
	
	velocity = lerp(velocity, -dir * camera_move_speed, delta * weight)
	velocity = velocity.normalized() * clampf(velocity.length(), -camera_move_speed, camera_move_speed)
	
	position += velocity * delta

# --- public methods ---
func load_level(level : LevelResource) -> void:
	overworld.subworld_res = level.overworld
	overworld.update()
	
	subworld.subworld_res = level.subworld
	subworld.update()

func load_inspector_profile() -> void:
	Global.inspector.set_target(Global.main_editor.level, profile.instantiate())
