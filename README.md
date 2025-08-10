# Crystal Oracle - Nushell Number Guessing Game

**AI Development Test Project**  
Created in Replit on August 10, 2025  
Developer: Darrell D (dirtslayer@gmail.com)

A mystical terminal-based number guessing game built with Nushell that features dynamic choice filtering and interactive feedback.

## Game Description

The Crystal Oracle holds a secret number between 1 and 10. Your task is to divine this sacred number using your intuition and the crystal's mystical guidance. With each guess, the oracle provides direction ("higher" or "lower") and filters the remaining possible choices, making each subsequent guess more strategic.

## Features

- **Arrow Key Navigation**: Use ↑/↓ arrows to navigate choices, Enter to select
- **Dynamic Choice Filtering**: After each guess, only valid remaining numbers are shown
- **Fantasy Theme**: Mystical language and emojis create an immersive experience  
- **Full Screen Interface**: Clean, immersive terminal display with screen clearing
- **Attempt Tracking**: Shows your guessing journey and remaining attempts
- **Replay Option**: Continue consulting the oracle with multiple rounds
- **Strategic Gameplay**: Filtered choices encourage logical thinking

## How to Play

1. **Installation Requirements**: 
   - Nushell (version 0.90+)
   
2. **Run the Game**:
   ```bash
   # Run the Crystal Oracle game
   nu number_oracle.nu
   
   # OR use the shell script
   ./run_game.sh
   ```

3. **Gameplay**:
   - The crystal chooses a number between 1-10
   - You have up to 6 attempts to find it
   - Use ↑/↓ arrows to navigate the choice list, Enter to select
   - The crystal whispers "higher" or "lower" 
   - Only remaining valid choices are shown
   - Win by finding the number within the attempt limit!

## Game Mechanics

### Choice Filtering System
- Start with choices: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
- If you guess 3 and the answer is "higher", remaining choices become: [4, 5, 6, 7, 8, 9, 10]
- If you then guess 8 and the answer is "lower", choices become: [4, 5, 6, 7]
- This continues until you find the number or run out of attempts

### Validation Features
- Prevents duplicate guesses
- Rejects numbers outside 1-10 range
- Won't accept numbers already eliminated
- Handles non-numeric input gracefully

### Scoring & Feedback
- Success message shows the number of attempts taken
- Displays your complete guessing journey
- Motivational fantasy-themed messages throughout

## Technical Implementation

Built entirely in Nushell script language featuring:
- **Pure Nushell** - No bash calls or external dependencies
- **Native Input List** - Uses built-in `input list` for arrow key navigation
- List filtering and manipulation using `where` clauses
- **Clean Display** - Native `ansi` commands and `clear` function
- Functional programming patterns with Nushell pipelines
- Mutable state management for game progression

## File Structure

- `number_oracle.nu` - Main Crystal Oracle game script
- `run_game.sh` - Simple shell script to launch the game
- `README.md` - This documentation  
- `replit.md` - Project architecture and development notes

## Example Game Session

```
🔮 Welcome to the Crystal Oracle! 🔮
The mystical crystal holds a number between 1 and 10...

Available numbers: 1, 2, 3, 4, 5, 6, 7, 8, 9, 10

🔍 Attempt 1/6 - Your guess: 5
🔮 Higher...
Remaining: 6, 7, 8, 9, 10

🔍 Attempt 2/6 - Your guess: 8  
🔮 Lower...
Remaining: 6, 7

🔍 Attempt 3/6 - Your guess: 7

🎉 ✨ MYSTICAL SUCCESS! ✨ 🎉
The crystal reveals: 7
Found in 3 attempts!
Your path: 5 → 8 → 7
```

Enjoy your mystical journey with the Crystal Oracle!