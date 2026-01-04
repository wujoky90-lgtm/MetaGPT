# Candy Cat Castle (Godot 4) — Android/iOS Sample

A lightweight Godot 4 project skeleton for a cute cat-themed match-3 adventure inspired by Candy Crush and dreamlike castle building.

## Folder Structure
- `project.godot`: Godot project config pre-filled with mobile-friendly defaults.
- `scenes/Main.tscn`: Bootstrap scene loading the board and UI.
- `scripts/Board.gd`: Match-3 grid logic with power-up hooks.
- `scripts/CatCompanion.gd`: Passive perk definitions for cat helpers.
- `scripts/Decorations.gd`: Castle decoration data stub.
- `assets/` (not included): Add your textures, sprite sheets, fonts, and audio here.

## Quick Start
1. Install [Godot 4.x](https://godotengine.org/download). 
2. Open this folder as a project in Godot.
3. Set `scenes/Main.tscn` as the main scene (Project Settings → Run → Main Scene).
4. Press **Play** to run the placeholder vertical slice.

## Exporting to Mobile
1. Install Godot's official export templates (Editor → Manage Export Templates).
2. Add Android and iOS export presets (Project → Export) with the following suggestions:
   - Android: **Renderer** Mobile, **Texture Format** ETC2 (fallback ETC), **Arch** arm64.
   - iOS: **Renderer** Mobile, **Texture Format** ASTC, enable **App Transport Security** exception if needed for remote assets.
3. Set **Display** → **Window** → **Stretch** mode to `viewport` with aspect `keep_height` to respect device ratios.
4. Configure icons, splash screens, and signing keys (Android keystore / iOS provisioning profile).

## Notes
- Scripts include comments pointing to areas where you can extend combos, boosters, and castle upgrades.
- Use Godot's `Vibrate` singleton on Android and `DisplayServer` haptics on iOS for tactile feedback.
- Asset loading is kept synchronous for clarity; switch to `ResourceLoader.load_threaded_request` for production.
