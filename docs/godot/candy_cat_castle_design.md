# Candy Cat Castle — Godot Match-3 Design

## Concept
Candy Cat Castle combines match-3 puzzle mechanics with a whimsical cat kingdom. Players clear candy tiles to rebuild a dreamy castle for feline residents. The tone stays cute, colorful, and optimistic.

## Core Loop
1. Solve match-3 boards within a move budget.
2. Earn stars and coins for completing objectives (clear jelly, rescue kittens, collect fish treats).
3. Spend stars to unlock story beats and decorate the castle with cat-themed rooms.

## Gameplay Pillars
- **Accessible Match-3**: Tap/drag swaps to form matches of three or more candy icons.
- **Cat Companions**: Collect cats with passive perks (extra moves, power-up drop rates).
- **Castle Building**: Place decorations that alter board modifiers (bonus fish candies, stronger power-ups).
- **Events**: Time-limited quests (fish festival, yarn run) with leaderboard-friendly scoring.

## Visual & Audio Direction
- Palette: pastel pinks, mints, sky blues; soft gradients.
- Characters: round-faced cats with large eyes; subtle idle bounces.
- Tiles: candies shaped like fish, paw prints, yarn balls.
- UI: pill-shaped buttons, sticker-like badges, heart and fishbone icons.
- Audio: airy music box melodies; soft pop and purr feedback on matches.

## Monetization & Progression
- **Lives**: Rechargeable hearts used to start levels; optional ads for refills.
- **Boosters**: Lollipop (destroy one tile), Fish Rocket (row/column clear), Yarn Bomb (area clear).
- **Season Pass**: Cosmetics and premium cat companions; non-pay-to-win power balance.
- **Daily Login**: Cat stamps leading to weekly gifts.

## Level Design Notes
- Early levels teach swapping, blocking tiles (jelly, chains), and power-up combos.
- Mid-game introduces directional fish rockets and yarn bomb fusions.
- Boss stages use larger boards with obstacle spawners (mischievous mice dropping blockers).

## Technical Outline (Godot 4)
- **Engine**: Godot 4.x, GDScript.
- **Scenes**: `Main` (boot/flow), `Board` (match-3), `UI` (HUD), `Castle` (decor placement).
- **Data**: Levels defined via JSON resources to allow rapid iteration.
- **Animations**: Tweens for tile swaps, shader-based candy shine.
- **Platforms**: Android/iOS export presets; uses Godot's official export templates.

## Mobile Export Considerations
- Target 60 FPS; enable ETC2/ASTC textures for Android and ASTC for iOS.
- Use compressed audio streams; limit draw calls with atlases.
- Implement safe area padding on iOS (DisplayServer). 
- Integrate haptics via Godot's vibration APIs and iOS UIKit feedback where possible.

## MVP Scope
- 30 handcrafted levels with basic blockers (jelly, chocolate) and 3 power-up types.
- Cat companion collection with 5 starter cats and perk progression.
- Castle hub with 10 upgrade nodes (room visuals + passive buff toggles).

## Next Steps
- Build a vertical slice with 10 levels, 1 cat companion, and partial castle hub.
- Wire analytics hooks (optional) behind a privacy-friendly toggle.
- Conduct device profiling on mid-tier Android and iPhone 12-class hardware.
