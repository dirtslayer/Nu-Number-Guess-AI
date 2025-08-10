#!/usr/bin/env nu

# Crystal Oracle - Number Guessing Game in Nushell
print "🔮 Welcome to the Crystal Oracle! 🔮"
print "The mystical crystal holds a number between 1 and 10..."
print ""

# Main game function
def game [] {
    let secret = (random int 1..10)
    mut choices = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
    mut attempts = []
    let max_tries = 6
    
    print $"Available numbers: (($choices | each {|x| $x | into string} | str join ', '))"
    print ""
    
    for try in 1..$max_tries {
        let guess_input = (input $"🔍 Attempt ($try)/($max_tries) - Your guess: ")
        
        let guess = try {
            $guess_input | into int
        } catch {
            print "Please enter a valid number!"
            continue
        }
        
        if $guess < 1 or $guess > 10 {
            print "Number must be between 1 and 10!"
            continue
        }
        
        if $guess in $attempts {
            print "You already tried that number!"
            continue
        }
        
        if not ($guess in $choices) {
            print $"That number is not in the remaining choices: (($choices | each {|x| $x | into string} | str join ', '))"
            continue
        }
        
        $attempts = ($attempts | append $guess)
        
        if $guess == $secret {
            print ""
            print "🎉 ✨ MYSTICAL SUCCESS! ✨ 🎉"
            print $"The crystal reveals: ($secret)"
            print $"Found in ($attempts | length) attempts!"
            print $"Your path: (($attempts | each {|x| $x | into string} | str join ' → '))"
            return true
        }
        
        if $guess < $secret {
            print "🔮 Higher..."
            $choices = ($choices | where $it > $guess)
        } else {
            print "🔮 Lower..."  
            $choices = ($choices | where $it < $guess)
        }
        
        print $"Remaining: (($choices | each {|x| $x | into string} | str join ', '))"
        print ""
    }
    
    print "💀 The crystal fades... The number was: ($secret)"
    return false
}

# Play loop
loop {
    let won = (game)
    print ""
    
    let again = (input "Play again? (y/n): ")
    if not (($again | str downcase) in ["y", "yes"]) {
        break
    }
    print ""
    print "---"
    print ""
}

print "🌙 Thanks for consulting the Crystal Oracle! 🌙"