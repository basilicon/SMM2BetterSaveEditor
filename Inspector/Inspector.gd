class_name Inspector
extends ScrollContainer

# --- exports ---
@export_subgroup("Node Linkers")
@export var profile_container : Container

# --- private variables ---
var _target_object : Object
var _target_profile : VBoxContainer

# --- overrides ---
func _ready():
	if Global.inspector != null:
		Global.inspector.queue_free()
	Global.inspector = self
	
	if _target_profile != null:
		_update_profile()
	

# --- public methods ---
func set_target(target_object : Object, target_profile : VBoxContainer) -> void:
	_target_object = target_object
	_target_profile = target_profile
	
	if is_node_ready():
		_update_profile()

# --- private methods ---
func _update_profile() -> void:
	while profile_container.get_child_count() > 0:
		var child : Node = profile_container.get_child(0)
		profile_container.remove_child(child)
		child.queue_free()
	profile_container.add_child(_target_profile)
	
	for child in _target_profile.get_children():
		if child is HSeparator: continue
		
		var item = child.get_child(0).get_child(0).get_child(1)
		if item == null: continue
		
		var property_name : String = item.get_meta("property_name")
		var caller = _make_update_property_callable(property_name)
		var value = _target_object.get(property_name)
		
		if item is SpinBox:
			item.value = value
			item.value_changed.connect(caller)
		elif item is OptionButton:
			item.selected = item.get_item_index(value)
			item.item_selected.connect(func(idx): caller.call(item.get_item_id(idx)))
		elif item is LineEdit:
			item.text = value
			item.text_changed.connect(caller)
		elif item is TextEdit:
			item.text = value
			item.text_changed.connect(func(): caller.call(item.text))
		else:
			printerr("ERROR: Failed to find valid Inspector type for item %s" % child.name)

func _make_update_property_callable(prop_name : String) -> Callable:
	return func(x):
		_target_object.set(prop_name, x)
		if Global.selected_obj_view != null and is_instance_valid(Global.selected_obj_view):
			if Global.selected_obj_view.obj_res == _target_object:
				Global.selected_obj_view.update()
