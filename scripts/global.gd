extends Node

var inspector : Inspector
var main_editor : MainEditor

enum ToolMode { SELECT, PLACE_GROUND, ERASE_GROUND, PLACE_OBJECT, ERASE_OBJECT }

var active_tool : ToolMode = ToolMode.SELECT
var selected_object_id : int = 0 # Corresponds to ObjResource.ObjId
var grid_snap : bool = true
var selected_obj_view : Node = null # Holds the current selected ObjView

signal tool_changed(new_tool: ToolMode)
signal object_selected(obj_view: Node)
signal object_deselected()

func select_object(obj_view: Node) -> void:
	if selected_obj_view != null and is_instance_valid(selected_obj_view):
		selected_obj_view.deselect()
	selected_obj_view = obj_view
	if obj_view != null:
		object_selected.emit(obj_view)
	else:
		object_deselected.emit()

func deselect_object() -> void:
	select_object(null)
