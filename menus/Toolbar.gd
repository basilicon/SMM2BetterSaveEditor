extends PanelContainer

@export var select_btn : Button
@export var draw_ground_btn : Button
@export var erase_ground_btn : Button
@export var place_obj_btn : Button
@export var erase_obj_btn : Button
@export var grid_snap_check : CheckBox
@export var obj_select_dropdown : OptionButton

var tool_group : ButtonGroup

func _ready() -> void:
	# Create ButtonGroup for tool selection (radio-like behavior)
	tool_group = ButtonGroup.new()
	select_btn.button_group = tool_group
	draw_ground_btn.button_group = tool_group
	erase_ground_btn.button_group = tool_group
	place_obj_btn.button_group = tool_group
	erase_obj_btn.button_group = tool_group
	
	# Connect buttons
	select_btn.pressed.connect(func(): _set_tool(Global.ToolMode.SELECT))
	draw_ground_btn.pressed.connect(func(): _set_tool(Global.ToolMode.PLACE_GROUND))
	erase_ground_btn.pressed.connect(func(): _set_tool(Global.ToolMode.ERASE_GROUND))
	place_obj_btn.pressed.connect(func(): _set_tool(Global.ToolMode.PLACE_OBJECT))
	erase_obj_btn.pressed.connect(func(): _set_tool(Global.ToolMode.ERASE_OBJECT))
	
	grid_snap_check.toggled.connect(_on_grid_snap_toggled)
	obj_select_dropdown.item_selected.connect(_on_obj_selected)
	
	# Initial states
	select_btn.button_pressed = true
	grid_snap_check.button_pressed = Global.grid_snap
	_update_dropdown_visibility()
	
	# Add some micro-animations on hover for all buttons!
	for btn in [select_btn, draw_ground_btn, erase_ground_btn, place_obj_btn, erase_obj_btn, grid_snap_check]:
		btn.mouse_entered.connect(func(): _animate_hover(btn, true))
		btn.mouse_exited.connect(func(): _animate_hover(btn, false))

func _set_tool(mode: Global.ToolMode) -> void:
	Global.active_tool = mode
	Global.tool_changed.emit(mode)
	_update_dropdown_visibility()
	
	# If switching away from SELECT, clear object selection
	if mode != Global.ToolMode.SELECT:
		Global.deselect_object()

func _on_grid_snap_toggled(toggled: bool) -> void:
	Global.grid_snap = toggled

func _on_obj_selected(index: int) -> void:
	Global.selected_object_id = obj_select_dropdown.get_item_id(index)

func _update_dropdown_visibility() -> void:
	obj_select_dropdown.visible = (Global.active_tool == Global.ToolMode.PLACE_OBJECT)

func _animate_hover(btn: Control, is_hover: bool) -> void:
	var target_scale = Vector2(1.05, 1.05) if is_hover else Vector2.ONE
	var tween = create_tween().set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUAD)
	tween.tween_property(btn, "scale", target_scale, 0.1)
