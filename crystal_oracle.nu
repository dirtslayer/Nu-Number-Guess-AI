#!/usr/bin/env nu

# Crystal Oracle - Fantasy Number Guessing Game
# A mystical terminal adventure in Nushell

print "🔮 Welcome to the Crystal Oracle's Number Quest! 🔮"
print ""
print "The ancient crystal holds a secret number between 1 and 10..."
print "Use your intuition to divine the sacred truth!"
print ""

def play_game [] {
    # Generate the secret number
    let target = (random int 1..10)
    mut remaining_choices = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
    mut guesses = []
    mut attempts = 0
    let max_attempts = 6
    
    print "🌟 The crystal shimmers with mystical energy..."
    print $"Available numbers: ($remaining_choices | str join ', ')"
    print ""
    
    while $attempts < $max_attempts {
        # Get user input
        let guess_str = (input $"🔍 Enter your divine guess \(1-10\): ")
        
        # Convert to number, handle errors
        let guess = try { 
            $guess_str | into int
        } catch { 
            print "⚠️ The crystal only accepts sacred numbers! Try again."
            continue 
        }
        
        # Validate range
        if $guess < 1 or $guess > 10 {
            print "⚠️ The crystal rejects numbers beyond the sacred range (1-10)!"
            continue
        }
        
        # Check if already guessed
        if $guess in $guesses {
            print "⚠️ You've already tried that number! The spirits remember..."
            continue
        }
        
        # Check if still a valid choice
        if not ($guess in $remaining_choices) {
            print "⚠️ That number is no longer among the possibilities!"
            print $"Available choices: ($remaining_choices | str join ', ')"
            continue
        }
        
        # Record the guess
        $attempts = $attempts + 1
        $guesses = ($guesses | append $guess)
        
        # Check if correct
        if $guess == $target {
            print ""
            print "🎉 ✨ MYSTICAL SUCCESS! ✨ 🎉"
            print $"The crystal reveals its secret: ($target)"
            print $"You achieved enlightenment in ($attempts) attempts!"
            print $"Your mystical journey: ($guesses | str join ' → ')"
            print ""
            return true
        }
        
        # Provide directional feedback and filter choices
        if $guess < $target {
            print "🔮 The crystal whispers: 'The sacred number dwells HIGHER...'"
            $remaining_choices = ($remaining_choices | where $it > $guess)
        } else {
            print "🔮 The ancient spirits murmur: 'The sacred number rests LOWER...'"
            $remaining_choices = ($remaining_choices | where $it < $guess)
        }
        
        print $"🌟 Remaining possibilities: ($remaining_choices | str join ', ')"
        print $"Attempts made: ($guesses | str join ', ') | Left: ($max_attempts - $attempts)"
        print ""
    }
    
    # Max attempts reached - game over
    print ""
    print "💀 The crystal's energy fades to darkness... 💀"
    print $"The sacred number was: ($target)"
    print $"Your valiant attempts: ($guesses | str join ' → ')"
    print ""
    return false
}

def ask_play_again [] {
    let response = (input "🎲 Do you wish to consult the oracle again? (y/n): ")
    ($response | str downcase) in ["y", "yes"]
}

# Main game loop
loop {
    let won = (play_game)
    
    if $won {
        print "🌟 The crystal bestows its blessing upon you! 🌟"
    } else {
        print "🌙 The mysteries remain... but knowledge grows with each attempt. 🌙"
    }
    print ""
    
    if not (ask_play_again) {
        break
    }
    print ""
    print "---"
    print ""
}

print "🌙 May the mystical wisdom guide your future paths! 🌙"
print "Thank you for consulting the Crystal Oracle!"