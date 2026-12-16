# Witch Hunt

A 2D pixel-art action game made in **Godot 4**. You are a dragon flying over a moonlit valley, burning down the witch-hunters that march in from both sides, while dodging the magic bolts they fire back.

**▶ Play in your browser:** _add your GitHub Pages link here_

## Controls

| Action | Input |
|---|---|
| Fly | WASD or arrow keys |
| Breathe fire | Hold left mouse button (aims at the cursor) |
| Start / Resurrect | Click the button or press Enter |

## Features

- Title screen, game over screen with Resurrect / Menu, and music that fades between screens
- Witches spawn from off-screen, walk along the ground with gravity, and shoot back from their staffs
- Difficulty ramps up: every kill makes the next witch spawn sooner
- Health bar with invincibility frames (the dragon blinks while it can't be hit)
- Screen shake, sound effects with random pitch, endless scrolling ground
- All pixel art, sound effects and music were made for this project

## What I learned

- Godot scenes and nodes, `CharacterBody2D` vs `Area2D`, collision layers and masks
- Signals to keep code decoupled (enemies and player announce events, the main scene reacts)
- Spawning scenes at runtime, groups, tweens, pausing the game tree
- Exporting to the web and hosting on GitHub Pages
