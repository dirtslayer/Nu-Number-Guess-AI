# Overview

This is a terminal-based number guessing game built with Nushell featuring dynamic choice filtering and interactive feedback. The "Crystal Oracle" is a mystical terminal adventure where players divine sacred numbers between 1-10 using strategic guessing enhanced by filtered choices.

The project is a single Nushell script that provides an immersive command-line gaming experience with fantasy theming, native `input list` selection, attempt tracking, and replay functionality. The game implements intelligent choice filtering - after each guess, only remaining valid numbers are shown, making gameplay more strategic and educational.

# User Preferences

Preferred communication style: Simple, everyday language.

# System Architecture

## Terminal Game Architecture

This is a single-file Nushell script that implements a complete terminal-based gaming experience:

### Core Technology Stack
- **Nushell** (version 0.93+) - Modern shell with functional programming features
- **Pure Script Implementation** - No external dependencies, web frameworks, or JavaScript
- **Cross-platform** - Runs on any system with Nushell installed
- **Terminal-only** - No web interface, browsers, or GUI components

### Game Logic Features
- **Dynamic Choice Filtering** - Remaining valid numbers update after each guess
- **Native Input List** - Uses Nushell's built-in `input list` for arrow key navigation
- **Attempt Tracking** - Records and displays the complete guessing journey
- **Fantasy Theming** - Mystical language and Unicode symbols for immersive experience
- **Replay System** - Continuous gameplay with multiple rounds
- **Screen Management** - Uses `clear` function for clean display transitions

### Technical Implementation
- **Pure Nushell** - No bash calls or external dependencies
- **Functional Programming** - Uses Nushell pipelines and list operations
- **Mutable State Management** - Tracks game state with mutable variables
- **Native Input Handling** - Built-in `input list` for user selection
- **List Processing** - Advanced filtering using `where` clauses and predicates
- **Terminal Display** - Native `ansi` commands and `clear` function

## File Structure

### Primary Files
- `number_oracle.nu` - Main game script with complete functionality using native `input list`
- `README.md` - Comprehensive documentation and usage instructions

### Development Files
- `replit.md` - Project configuration and architectural documentation

## Game Mechanics Implementation

### Choice Filtering Algorithm
1. Initialize with full range [1-10]
2. After each guess, filter based on "higher" or "lower" feedback
3. Display remaining valid choices to guide player strategy
4. Continue until number found or maximum attempts reached

### Validation System
- Range checking (1-10 only)
- Duplicate guess prevention
- Invalid choice rejection
- Non-numeric input handling

### User Experience Features
- Clear visual feedback with Unicode symbols
- Progressive difficulty through choice reduction
- Achievement tracking with attempt counting
- Engaging fantasy narrative throughout gameplay