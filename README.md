# Generative Newspaper Grid Art - BLOCK OF MEDIA

## Description

This project is a generative art piece created in **Processing** that simulates a dynamic newspaper-like grid layout. It combines images, Chinese text, and algorithmically generated word clusters to create an evolving visual composition. The program also incorporates a date progression to mimic the staking of newspaper piles.

---

## Features

- **Grid-Based Layout:** Tiles are arranged in a structured grid with adjustable spacing and size.
- **Dynamic Text:** Each tile can display randomly selected Chinese words from a loaded XML dictionary file.
- **Image Integration:** Tiles occasionally display small images (eye, lips, ear) to add visual variation.
- **Date Display:** The canvas displays a date that automatically increments with each frame.
- **User Interaction:** Use keyboard controls to modify randomness and pause/resume drawing.
- **Opacity Control:** Background texture can blend with tiles using transparency.

---

## How to use

1. Ensure the following assets are in the `data` folder:
   - `texture.jpg` (background texture)
   - `eye.jpeg`, `lips.jpeg`, `ear.jpeg` (images for tiles)
   - `dictionary.xml` (XML file containing Chinese words)
   - `FZShuSong-Z01 Regular.ttf` (font file)
2. Open the .pde file in Processing.
3. Run the sketch.
4. Use keyboard shortcuts 1 to 7 to control the randomization of sketch.

---

## Shortcut Explain

  - `1` – Set randomness to 0 (no jitter)
  - `2` – Set randomness to 10
  - `3` – Set randomness to 50 (high jitter)
  - `4` – Pause drawing of new tiles
  - `5` – Resume drawing
  - `6` – Stop looping the draw function
  - `7` – Resume looping

---

## Code Overview

- **`setup()`**: Initializes canvas, loads assets, and sets up variables.
- **`draw()`**: Updates the canvas each frame with grid tiles, text, and images; increments the date.
- **`drawSquare()`**: Generates individual tiles with optional images and randomized text rotation.
- **`wordGenerator()`**: Pulls random words from the XML dictionary to populate text tiles.
- **`keyPressed()`**: Handles user input for controlling randomness and looping.

---

## Dependencies

- Processing 4.x or higher
- Java (comes bundled with Processing)

---

## Notes

- N/A




# Block-Of-Media---Generative-Newspaper-Grid-Art
