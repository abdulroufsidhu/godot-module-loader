extends Control

@onready var url_input = $VBoxContainer/UrlInput
@onready var modules_container = $VBoxContainer/ModulesContainer
@onready var downloader = $Downloader

const MODULES_DIR = "user://modules"

func _ready():
	if not DirAccess.dir_exists_absolute(MODULES_DIR):
		DirAccess.make_dir_absolute(MODULES_DIR)
	load_modules()
	$VBoxContainer/DownloadButton.pressed.connect(download_module)

func download_module():
	var url = url_input.text.strip_edges()
	if url.is_empty():
		push_warning("No URL entered")
		return
	await downloader.download_and_extract(url, MODULES_DIR)
	load_modules()
func load_modules():
	# Clear previous module buttons
	for child in modules_container.get_children():
		child.queue_free()

	var dir = DirAccess.open(MODULES_DIR)
	if not dir:
		return

	dir.list_dir_begin()
	var name = dir.get_next()
	while name != "":
		if dir.current_is_dir():
			var path = MODULES_DIR + "/" + name + "/manifest.json"
			print(dir.get_files())
			print("loaded module is " , path)
			if FileAccess.file_exists(path):
				var json_text = FileAccess.get_file_as_string(path)
				var parsed = JSON.parse_string(json_text)
				if typeof(parsed) == TYPE_DICTIONARY:
					var btn_scene = load("res://ui/module_button.tscn")
					var btn = btn_scene.instantiate()
					btn.setup(name, parsed, MODULES_DIR)
					modules_container.add_child(btn)
					btn.on_module_deleted.connect(func():
						load_modules()
					)
		name = dir.get_next()
	dir.list_dir_end()
