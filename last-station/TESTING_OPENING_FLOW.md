# Opening Flow Test

Run the project. The main scene now starts at `res://scenes/ui/Opening.tscn`.

1. Press `E` through the black-screen opening narration.
2. Arrive at the station on Day 1.
3. Talk to the Stationmaster near the platform.
4. Talk to the Old Man during the day for the strawberry jam hint.
5. Wait for the HUD time to reach Night. The train and passenger appear at night.
6. Talk to the Mysterious Passenger to start `strawberry_jam_01`.
7. Inspect the Old Pantry near the station platform to get Strawberry Jam.
8. Return to the Mysterious Passenger and press `E`.
9. Read the completion dialogue.
10. The passenger fades out, then the player says: "Where did they go...?"

Controls:
- Move: `WASD` or arrow keys
- Interact / continue dialogue: `E`

Notes:
- This is a placeholder vertical slice. It uses simple rectangles instead of final pixel art.
- The word "ghost" is intentionally not used in the dialogue.
- Quest state is tracked during the session through `QuestManager`.
- Press `Esc` to open Settings. The Language tab currently offers English and Korean.
- Each time phase lasts 5 real minutes during this demo.
- Debug shortcut: hold `F8` to jump to Day 2 Night for quest testing.
- Debug shortcut: press `F7` to add Strawberries x3 and Sugar x1.

Strawberry Jam Quest Demo:
1. Confirm HUD starts with Coins 0 and Seeds 3.
2. Plant seeds in the soil plots near the lodging.
3. Water them once.
4. Use `F8` or wait until Day 2 Night.
5. If using the normal route, water again on Day 2 and harvest when ripe.
6. At Day 2 Night, turn on Platform Lights at the station.
7. Talk to the Mysterious Passenger after the train appears.
8. Talk to the Old Man to unlock the recipe.
9. Inspect the lodging pantry for Sugar x1.
10. Use the kitchen counter to cook Strawberry Jam.
11. Return to the passenger and complete the quest.
