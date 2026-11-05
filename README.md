# TopDown 2D — Island Life Prototype

<p align="center">
  <strong>A small top-down game prototype focused on exploration, farming, and a slower pace of life.</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Engine-Godot%204.7-478cbf?logo=godot-engine&logoColor=white" alt="Godot 4.7">
  <img src="https://img.shields.io/badge/Language-GDScript-478cbf" alt="GDScript">
  <img src="https://img.shields.io/badge/Genre-Life%20Sim%20%7C%20Top--Down-6b8e23" alt="Life simulation and top-down">
  <img src="https://img.shields.io/badge/Status-Prototype-orange" alt="Prototype">
</p>

## Overview

This repository contains an early **2D top-down game prototype** made with Godot. Its intended direction is a quiet island life-simulation experience: explore a small environment, spend time around a beach house, grow plants, and interact with the surrounding world.

The current branch is a technical and visual prototype, not a complete game. The island-life concept describes the project's direction; the gameplay systems are still being developed.

## Project direction

The long-term design aims to focus on:

- **Exploration:** move around a compact island and discover its different areas.
- **Gardening:** cultivate plants and gradually develop the player's surroundings.
- **A peaceful atmosphere:** prioritize a relaxed pace instead of combat-driven progression.
- **A lived-in environment:** use a beach-side home, vegetation, animals, and environmental details to make the island feel welcoming.

These are design goals, not a claim that all of these systems are already implemented.

## Current prototype

The repository currently includes:

- Top-down player movement using the keyboard.
- Idle and walking animations for the player character.
- A tile-based environment built with Godot's `TileMapLayer`.
- Environment assets for grass, paths, trees, a house, crops, and fences.
- A basic chicken character with a simple orientation response to the player's horizontal position.
- A custom `canvas_item` shader that distorts a water texture to create a moving-wave effect.
- A camera script that positions the camera according to screen-sized areas.

### Planned gameplay systems

The current source does not yet contain complete implementations for the following systems:

- Planting, crop growth, and harvesting.
- Inventory and item management.
- Persistent world or player saves.
- A day/night cycle, calendar, or weather.
- A broader interaction system for objects, animals, and the environment.

They can be developed incrementally as the prototype takes shape.

## Technology

| Component | Current setup |
|---|---|
| Engine | Godot 4.7 |
| Language | GDScript |
| Game type | 2D top-down |
| Rendering | GL Compatibility |
| Logical viewport | 576 × 324 |
| Input | Keyboard actions configured in `project.godot` |

The project is configured for Godot's Compatibility renderer. A matching Godot 4.7 installation is recommended when opening the project.

## Getting started

1. Install [Godot 4.7](https://godotengine.org/download/).
2. Clone or download this repository.
3. Open Godot's Project Manager.
4. Select **Import** and choose the repository's `project.godot` file.
5. Open the imported project.

### Running the current scene

The project does not currently define `run/main_scene` in `project.godot`. To run the existing prototype scene:

1. Open `res://Src/Levels/test.tscn` from the FileSystem panel.
2. Run the current scene with **F6**.

A dedicated project entry scene still needs to be selected before **F5 (Run Project)** can be used as the normal launch workflow.

## Controls

| Input | Action |
|---|---|
| W | Move up |
| A | Move left |
| S | Move down |
| D | Move right |

The actions are named `move_up`, `move_down`, `move_left`, and `move_right` in the project input map.

## Repository structure

```text
.
├── Assets/
│   ├── Character/
│   ├── Farm Animals/
│   ├── Objects/
│   ├── Tileset/
│   └── Water/
├── Src/
│   ├── Levels/
│   │   ├── galinha.gd
│   │   ├── test.gdshader
│   │   └── test.tscn
│   └── Playar/
│       ├── camera.gd
│       └── character_body_2d.gd
├── icon.svg
└── project.godot
```

- `Assets/` stores the visual resources used by the project.
- `Src/Levels/` contains the current test scene, its environment shader, and the chicken script.
- `Src/Playar/` contains the player movement and camera scripts.
- `project.godot` stores the project configuration, including the input map and rendering settings.

The directory name `Playar` reflects the current repository path; it has not been renamed to avoid breaking existing resource references.

## Development notes

This project is under active experimentation. Scene organization, gameplay architecture, asset selection, and the final feature set may change as the prototype develops.

When changing files or directories, preserve Godot's resource references. Renaming imported assets or moving scenes and scripts may require updating their paths and re-importing resources in the editor.

Bug reports and focused improvement proposals can be submitted through the [GitHub Issues](https://github.com/DarlysonGabriel/Game-TopDown-Test/issues) page.

## Assets and licensing

The current repository does not include a complete asset-credit document or a license file. The origin and reuse terms of the included visual assets should be verified and documented before redistribution. Do not assume that third-party assets are free to reuse just because they are present in the repository.

---

<p align="center">
  <sub>Early prototype by <a href="https://github.com/DarlysonGabriel">DarlysonGabriel</a>.</sub>
</p>

<!-- temporary GitHub write test -->
