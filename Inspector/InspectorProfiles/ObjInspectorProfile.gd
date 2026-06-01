extends VBoxContainer

func _ready() -> void:
	# Connect delete button if it exists
	var delete_btn = get_node_or_null("DeleteContainer/MarginContainer/HBoxContainer/DeleteButton")
	if delete_btn:
		delete_btn.pressed.connect(_on_delete_pressed)

func _on_delete_pressed() -> void:
	if Global.selected_obj_view != null and is_instance_valid(Global.selected_obj_view):
		Global.selected_obj_view.delete_self()
