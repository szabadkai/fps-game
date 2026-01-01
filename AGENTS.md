# Repository Guidelines

## Getting Started
- Use Godot 4.3 (stable) to open `project.godot`.
- Run the game from the editor with F5; use F6 to run the currently open scene.
- Ensure the import process completes after first open so assets are available.

## Project Structure & Module Organization
- `project.godot` defines the Godot 4.3 project entry point.
- `scenes/` contains main scenes like `main.tscn` and environment resources.
- `objects/` holds gameplay scenes and scripts (player, enemies, impacts).
- `scripts/` contains shared GDScript utilities (audio, HUD, weapons).
- `weapons/` stores weapon resource `.tres` definitions.
- `models/`, `sprites/`, `sounds/`, `fonts/` store game assets; `screenshots/` is for documentation media.

## Build, Test, and Development Commands
- Open `project.godot` in Godot 4.3 and run the main scene (F5).
- To run a specific scene (e.g., `objects/player.tscn`), open it and press F6.
- Exports/builds are handled via the Godot editor Export menu; no CLI scripts are included here.

## Coding Style & Naming Conventions
- Language: GDScript (`.gd`); keep indentation at 4 spaces.
- Scene files use snake_case (`player.tscn`, `main-environment.tres`).
- Scripts typically match their scene (`objects/player.gd` for `objects/player.tscn`).
- Keep node and resource names descriptive and consistent with Godot defaults.

## Testing Guidelines
- No automated test framework is configured in this repo.
- Validate changes by running the main scene and any affected object scenes.
- If you add tests or tools, document commands here and in `README.md`.

## Commit & Pull Request Guidelines
- No commit message convention is defined in this repo; use short, present-tense summaries (e.g., "Add recoil to blaster").
- PRs should include: a clear summary, steps to verify, and screenshots/GIFs for gameplay or UI changes.
- Link relevant issues or tasks when applicable.

## Configuration & Asset Notes
- Asset imports are tracked via `.import` files; avoid manual edits unless required by Godot.
- CC0 assets live under `models/`, `sprites/`, and `sounds/`; keep attribution notes intact in `README.md`.
