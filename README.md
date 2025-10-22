# Godot Module Loader

[![Made with Godot](https://img.shields.io/badge/Made%20with-Godot-478CBF?logo=godot-engine&logoColor=white)](https://godotengine.org/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](./LICENSE)
[![Status](https://img.shields.io/badge/Status-Active-brightgreen.svg)]()
[![Platform](https://img.shields.io/badge/Platform-Godot%204.5-blue.svg)]()

> A modular system for Godot that loads and runs other Godot projects **without export**.  
> Think of it as a **Godot Game Manager** — where all your Godot games can live, load, and run inside one unified base project.

---

## 🧩 Overview

**Godot Module Loader** enables dynamic loading of standalone Godot projects (modules) directly inside a host Godot project.  
Each module is a self-contained Godot project that can be developed, tested, and played **without exporting** or recompiling.

It’s a step toward modular, extensible, and pluggable Godot ecosystems — where a single base project can act as a launcher, hub, or framework for multiple games.

---

## 🚀 Key Features

- **Load Godot projects dynamically** — no exports required.  
- **Plug-and-play architecture** — drop a module into the `/modules` folder and it’s ready to load.  
- **Zero engine restarts** — swap between modules instantly.  
- **Foundation for a Godot Games Manager** — run all your Godot creations from a single base.  
- **Fully open-source** and extensible.

---

## 🧠 Use Cases

| Scenario | Description |
|-----------|-------------|
| 🕹️ **Game Manager** | Centralize and play all your Godot-based games without rebuilding or exporting. |
| 🔧 **Extensible Frameworks** | Build systems where features, screens, or mini-games are independent modules. |
| 🧩 **Mod Support** | Let players or contributors drop new modules that are instantly recognized and loadable. |
| 🎓 **Educational Platforms** | Host multiple small demos, tutorials, or training scenes in one Godot application. |

---

## 🧭 Migration Guide: Make Your Project Loadable

To make any existing Godot project compatible with the Module Loader:

1. **Create a new file called `manifest.json` and include this info:**
   ```
   {
      "name": "Sample Game",
      "version": "1.0",
      "entrypoint": "entrypoint.gd",
      "banner": "banner.png",
      "url": "https://example.com/modules/sample_game.zip"
   }
   ```

2. **Define a entrypoint.gd**  
   Ensure your module has a clear entry point with method start below is example:
   ```gdscript
    extends Node

    func start():
        var popup = Window.new()
        popup.title = "Example Module"
        popup.size = Vector2(300, 150)
    
        var label = Label.new()
        label.text = "Hello from Example Module!"
        label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
        label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
        popup.add_child(label)
    
        get_tree().root.add_child(popup)
        popup.popup_centered()
   ```

4. **Use relative paths**  
   Use `res://` or relative paths for assets to maintain portability.

5. **Keep the module self-contained**  
   Include all dependencies and avoid relying on the loader’s singletons or settings.

Once added, the loader will detect it automatically and allow instant launch — no additional setup needed.

---

## ⚙️ Current Limitations

- Shared input configuration: modules using different button layouts may conflict.  
- No per-module metadata system yet.

### 🧩 Roadmap

- ✅ Dynamic module discovery  
- 🔜 Per-module input configuration  
- 🔜 Auto-detection of entry scenes  
- 🔜 Module-defined metadata and settings  
- 🔜 Visual launcher UI  

> Future updates aim to allow each module to define its own settings and inputs **within its project**, so the loader can interpret them automatically.

---

## 💡 Concept Flow

1. Launch the base **Module Loader** project.  
2. The loader scans `/modules` for valid Godot projects.  
3. Select a module to load.  
4. The module runs instantly within the same Godot runtime.  
5. Exit and load another — no exports, no rebuilds.

---

## 🧰 Contributing

Contributions are welcome!  
If you have improvements, new module examples, or ideas for dynamic configuration systems — open a PR.

We’re especially looking for:
- Input system improvements  
- Per-module configuration support  
- Metadata auto-detection

---

## 📜 License

Licensed under the [MIT License](./LICENSE).  
Free for personal and commercial use.

---

## 🌐 Connect

If you build something with **Godot Module Loader**, share it!  
Let’s push the boundaries of modular Godot development together.

**#GodotEngine #GodotModuleLoader #GameDev**

---

### Created by [Abdul Rauf](https://github.com/abdulroufsidhu)  
*Inspired by the idea that Godot can be more than an engine — it can be an ecosystem.*
