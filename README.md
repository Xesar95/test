# 2D Talking Character (Godot 4)

A small, asset-free Godot 4 starter project featuring a procedural anime-inspired character placeholder. It demonstrates idle bobbing, blinking, mouth movement, and simple arm gestures. It uses no imported image slices yet.

## Run it

1. Download or clone this repository.
2. In Godot 4, choose **Import** and select this folder's `project.godot`.
3. Press **F6** or **F5** to run the project.

## Controls

- **Space** — toggle talking mouth animation.
- **G** — toggle arm gestures.

## Replace the placeholder with your art

The character is currently drawn procedurally in `scripts/character.gd` so the project runs without recut images. When separate transparent PNG parts are ready, add `Sprite2D` nodes for each part, parent them to `Bone2D` nodes under a `Skeleton2D`, and replace the drawing functions with the sprites. The current character is a visual prototype, not a finished production skeleton/skin rig.
