extends Node
class_name Downloader

signal download_completed()

func download_and_extract(url: String, base_path: String):
	print("Downloading:", url)
	var http := HTTPRequest.new()
	get_tree().root.add_child(http)
	var result := http.request(url)
	http.request_completed.connect(func(res, res_code, headers, body):
		if res != OK:
			push_error("Download failed: " + str(result))
			http.queue_free()
			return 
		
		# Save temp zip
		var tmp_path = base_path + "/temp.zip"
		var f = FileAccess.open(tmp_path, FileAccess.WRITE)
		f.store_buffer(body)
		f.close()
		
		# Extract ZIP
		var reader = ZIPReader.new()
		if reader.open(tmp_path) != OK:
			push_error("Invalid ZIP")
			return
		
		var extract_dir = base_path
		if not DirAccess.dir_exists_absolute(extract_dir):
			DirAccess.make_dir_absolute(extract_dir)
		
		for file_path in reader.get_files():
			var out_path:String = extract_dir + "/" + file_path
			if file_path.ends_with("/"):
				DirAccess.make_dir_recursive_absolute(out_path)
			else:
				DirAccess.make_dir_recursive_absolute(out_path.get_base_dir())
				var content = reader.read_file(file_path)
				var out_file = FileAccess.open(out_path, FileAccess.WRITE)
				out_file.store_buffer(content)
				out_file.close()
		reader.close()
		DirAccess.remove_absolute(tmp_path)
		http.queue_free()
		print("file downloaded successfully")
		print(OS.get_user_data_dir())
		download_completed.emit()
	)

func extract_mod_name(url: String) -> String:
	var parts = url.split("/")
	var name = parts[parts.size() - 1]
	if name.ends_with(".zip"):
		name = name.substr(0, name.length() - 4)
	return name
