class_name MainEditor
extends Control

@export_subgroup("Resources")
@export var bcd_file_dialog : PackedScene

@export_subgroup("Node Linkers")
@export var level_view : LevelView

# --- public variables ---
var level := LevelResource.new()

# --- overrides ---
func _ready():
	if Global.main_editor != null:
		Global.main_editor.queue_free()
	Global.main_editor = self
	
	level_view.load_inspector_profile()

# --- private methods ---
func _on_export_pressed():
	var dialog : FileDialog = bcd_file_dialog.instantiate()
	dialog.title = "Export Level"
	dialog.file_mode = FileDialog.FILE_MODE_SAVE_FILE

	dialog.file_selected.connect(_on_save_file)

	dialog.show()
	dialog.grab_focus()

func _on_save_file(file_path : String) -> void:
	var output_stream := StreamPeerBuffer.new()
	level.SaveToStream(output_stream)
	
	var encrypted := LevelCrypto.EncryptLevel(output_stream.data_array)
	
	var file := FileAccess.open(file_path, FileAccess.WRITE)
	file.store_buffer(encrypted)
	file.close()

func _on_load_pressed():
	var dialog : FileDialog = bcd_file_dialog.instantiate()
	dialog.title = "Load Level"
	dialog.file_mode = FileDialog.FILE_MODE_OPEN_FILE

	dialog.file_selected.connect(_on_load_file)

	dialog.show()
	dialog.grab_focus()

func _on_load_file(file_path : String) -> void:
	print("Opening and decrypting %s" % file_path)
	var data = FileAccess.get_file_as_bytes(file_path)
	
	var input_stream := StreamPeerBuffer.new()
	input_stream.data_array = LevelCrypto.DecryptLevel(data)
	
	print("Decryption successful.")
	
	level.LoadFromStream(input_stream)
	level_view.load_level(level)
	level_view.load_inspector_profile()

func _on_level_mouse_hitbox_pressed():
	level_view.load_inspector_profile()
