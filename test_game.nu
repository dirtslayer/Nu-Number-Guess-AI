#!/usr/bin/env nu

# Test script to demonstrate the game functionality
print "Testing the Crystal Oracle Number Guessing Game..."
print ""

# Test the core game logic
def test_game_logic [] {
    print "🔮 Simulating a game round..."
    
    let target = 7  # Fixed target for testing
    mut remaining_choices = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
    mut guesses = []
    
    print $"Target number (hidden): ($target)"
    print $"Initial choices: ($remaining_choices | str join ', ')"
    print ""
    
    # Simulate some guesses
    let test_guesses = [3, 8, 6, 7]
    
    for guess in $test_guesses {
        $guesses = ($guesses | append $guess)
        print $"Guess: ($guess)"
        
        if $guess == $target {
            print "🎉 ✨ MYSTICAL SUCCESS! ✨ 🎉"
            print $"Found the target in ($guesses | length) attempts!"
            print $"Journey: ($guesses | str join ' → ')"
            break
        } else if $guess < $target {
            print "🔮 The crystal whispers: 'The sacred number dwells HIGHER...'"
            $remaining_choices = ($remaining_choices | where $it > $guess)
        } else {
            print "🔮 The ancient spirits murmur: 'The sacred number rests LOWER...'"
            $remaining_choices = ($remaining_choices | where $it < $guess)
        }
        
        print $"Remaining choices: ($remaining_choices | str join ', ')"
        print ""
    }
}

test_game_logic