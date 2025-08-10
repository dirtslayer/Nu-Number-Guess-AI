#!/usr/bin/env nu

# Fantasy Number Guessing Game in Nushell
# A mystical terminal adventure where you divine the sacred number!

def main [] {
    print "🔮 Welcome to the Crystal Oracle's Number Quest! 🔮"
    print ""
    print "The ancient crystal holds a secret number between 1 and 10..."
    print "Use your intuition to divine the truth!"
    print ""
    
    game_loop
}

def game_loop [] {
    let target = (random int 1..10)
    mut remaining_choices = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
    mut guesses = []
    mut attempts = 0
    let max_attempts = 6
    
    print "🌟 The crystal shimmers with mystical energy..."
    print $"Available choices: (($remaining_choices | each { |x| $x | into string } | str join ', '))"
    print ""
    
    while $attempts < $max_attempts {
        let guess_input = (input "🔍 Enter your divine guess (1-10): ")
        
        # Try to convert input to integer
        let guess = try { $guess_input | into int } catch { -1 }
        
        # Validate input
        if $guess < 1 or $guess > 10 {
            print "⚠️  The crystal rejects numbers beyond the sacred range (1-10)!"
            continue
        }
        
        if $guess in $guesses {
            print "⚠️  You've already tried that number! The spirits remember..."
            continue
        }
        
        if not ($guess in $remaining_choices) {
            print "⚠️  That number is no longer among the possibilities!"
            print $"Available choices: (($remaining_choices | each { |x| $x | into string } | str join ', '))"
            continue
        }
        
        $attempts = $attempts + 1
        $guesses = ($guesses | append $guess)
        
        if $guess == $target {
            print ""
            print "🎉 ✨ MYSTICAL SUCCESS! ✨ 🎉"
            print $"The crystal reveals its secret: ($target)"
            print $"You achieved enlightenment in ($attempts) attempts!"
            print $"Your journey: (($guesses | each { |x| $x | into string } | str join ' → '))"
            print ""
            
            if (ask_play_again) {
                print ""
                game_loop
            } else {
                print "🌙 May the mystical wisdom guide your future paths! 🌙"
            }
            return
        }
        
        # Provide feedback and filter remaining choices
        if $guess < $target {
            print "🔮 The crystal whispers: 'The sacred number dwells HIGHER...'"
            $remaining_choices = ($remaining_choices | where $it > $guess)
        } else {
            print "🔮 The ancient spirits murmur: 'The sacred number rests LOWER...'"
            $remaining_choices = ($remaining_choices | where $it < $guess)
        }
        
        print $"🌟 Remaining possibilities: (($remaining_choices | each { |x| $x | into string } | str join ', '))"
        print $"Attempts made: (($guesses | each { |x| $x | into string } | str join ', ')) | Attempts left: (($max_attempts - $attempts))"
        print ""
    }
    
    # Game over - maximum attempts reached
    print ""
    print "💀 The crystal's energy fades to darkness... 💀"
    print $"The sacred number was: ($target)"
    print $"Your valiant attempts: (($guesses | each { |x| $x | into string } | str join ' → '))"
    print ""
    
    if (ask_play_again) {
        print ""
        game_loop
    } else {
        print "🌙 The mysteries await your return, brave seeker! 🌙"
    }
}

def ask_play_again [] {
    let response = (input "🎲 Do you wish to consult the oracle again? (y/n): ")
    $response == "y" or $response == "Y" or $response == "yes" or $response == "Yes"
}

# Run the game
main