extends BoxContainer

@onready var label:Label = $BoxContainer/VBox/Label
@onready var banner:TextureRect = $BoxContainer/Banner
@onready var launch_button:Button = $BoxContainer/VBox/ButtonsContainer/LaunchButton
@onready var refresh_button:Button = $BoxContainer/VBox/ButtonsContainer/RefreshButton
@onready var delete_button:Button = $BoxContainer/VBox/ButtonsContainer/DeleteButton

signal on_module_deleted()

var module_name: String
var module_code: String
var manifest: Dictionary
var base_path: String

func setup(code_name: String, manifest_data: Dictionary, base_dir: String):
	#module_name = name
	module_code = code_name
	manifest = manifest_data
	module_name = manifest.get("name")
	base_path = base_dir

func _ready() -> void:
	label.text = manifest.get("name")
	
	if manifest.has("banner"):
		var banner_path = base_path + "/" + module_code + "/" + manifest["banner"]
		if FileAccess.file_exists(banner_path):
			var texture = ImageTexture.new()
			var img := Image.load_from_file(banner_path)
			texture.set_image(img)
			banner.texture = texture
			banner.visible = true

	launch_button.pressed.connect(_on_launch_pressed)
	refresh_button.pressed.connect(_on_refresh_pressed)
	delete_button.pressed.connect(_on_delete_requested)
	
	# Only show refresh if url exists in manifest
	refresh_button.visible = manifest.has("url")

func _on_launch_pressed():
	var entry : String = base_path + "/" + module_code + "/" + manifest.get("entrypoint", "entrypoint.gd")
	var file = FileAccess.get_file_as_bytes(entry)
	print("entry %s " %entry)
	print("file is ", file)
	if FileAccess.file_exists(entry):
		var script = load(entry)
		var node = script.new()
		if node.has_method("start"):
			get_tree().root.add_child(node)
			node.start()
	else:
		push_error("Entrypoint not found for " + module_name)

func _on_refresh_pressed():
	if not manifest.has("url"):
		return
	print("Refreshing module:", module_name)
	var downloader = Downloader.new()
	get_tree().root.add_child(downloader)
	await downloader.download_and_extract(manifest["url"], base_path)
	get_tree().reload_current_scene()

func _on_delete_requested():
	var confirm = ConfirmationDialog.new()
	confirm.dialog_text = "Delete module '%s' permanently?" % manifest.get("name")
	add_child(confirm)
	confirm.confirmed.connect(func():
		var path = base_path + "/" + module_code
		print("confirmed to delete ", path)
		if DirAccess.dir_exists_absolute(path):
			print("trying to delete ", path)
			_delete_directory_recursive(path)
			print("🗑️ Deleted module:", module_name)
			on_module_deleted.emit()
		else:
			push_warning("Module not found: " + module_name)
	)
	confirm.popup_centered()

func _delete_directory_recursive(path: String):
	var dir = DirAccess.open(path)
	print(dir)
	if not dir:
		return
	dir.list_dir_begin()
	var name = dir.get_next()
	while name != "":
		var subpath = path + "/" + name
		if dir.current_is_dir():
			if name != "." and name != "..":
				_delete_directory_recursive(subpath)
		else:
			DirAccess.remove_absolute(subpath)
		name = dir.get_next()
	dir.list_dir_end()
	DirAccess.remove_absolute(path)
