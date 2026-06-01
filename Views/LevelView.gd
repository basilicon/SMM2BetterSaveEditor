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
@export var settings_button: Button

# --- private variables ---
var velocity : Vector2
var _is_panning := false
var _min_zoom := 0.2
var _max_zoom := 4.0

# --- overrides ---
func _ready() -> void:
	settings_button.pressed.connect(load_inspector_profile)

func _process(delta):
	# Only use keyboard if we're not actively panning with mouse
	if not _is_panning:
		var dir := Vector2(
			Input.get_axis("ui_left", "ui_right"),
			Input.get_axis("ui_up", "ui_down")
		)
		
		velocity = lerp(velocity, -dir * camera_move_speed, delta * weight)
		velocity = velocity.normalized() * clampf(velocity.length(), -camera_move_speed, camera_move_speed)
		
		position += velocity * delta

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_RIGHT or event.button_index == MOUSE_BUTTON_MIDDLE:
			if event.pressed:
				_is_panning = true
				Input.set_default_cursor_shape(Input.CURSOR_DRAG)
			else:
				_is_panning = false
				Input.set_default_cursor_shape(Input.CURSOR_ARROW)
				
		elif event.button_index == MOUSE_BUTTON_WHEEL_UP:
			if event.pressed:
				_zoom_camera(1.1)
		elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			if event.pressed:
				_zoom_camera(1.0 / 1.1)

	elif event is InputEventMouseMotion:
		if _is_panning:
			position += event.relative

# --- private methods ---

func _zoom_camera(zoom_factor: float) -> void:
	var old_zoom = scale.x
	var new_zoom = clampf(old_zoom * zoom_factor, _min_zoom, _max_zoom)
	if new_zoom == old_zoom:
		return
		
	var local_mouse = get_local_mouse_position()
	var screen_mouse = get_viewport().get_mouse_position()
	
	scale = Vector2(new_zoom, new_zoom)
	position = screen_mouse - local_mouse * new_zoom

# --- public methods ---
func load_level(level : LevelResource) -> void:
	# Clear existing selected object
	Global.deselect_object()
	
	overworld.subworld_res = level.overworld
	overworld.update()
	
	subworld.subworld_res = level.subworld
	subworld.update()

func load_inspector_profile() -> void:
	Global.inspector.set_target(Global.main_editor.level, profile.instantiate())
