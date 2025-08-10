#!/usr/bin/env nu

# Crystal Oracle - Number Guessing Game in Nushell
print "🔮 Welcome to the Crystal Oracle! 🔮"
print "The mystical crystal holds a number between 1 and 10..."
print "Navigate with arrow keys and select with Enter"
print ""

# Main game function
def game [] {
    clear
    let secret = (random int 1..10)
    mut choices = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
    mut attempts = []
    let max_tries = 6
    
    print "🔮 Welcome to the Crystal Oracle! 🔮"
    print "The mystical crystal holds a number between 1 and 10..."
    print ""
    print $"✨ The crystal energy swirls... Available numbers: (($choices | each {|x| $x | into string} | str join ', '))"
    print ""
    
    for try in 1..$max_tries {
        print $"🌟 Attempt ($try)/($max_tries)"
        print "🔍 Select your mystical choice:"
        
        let guess = ($choices | input list)
        
        if $guess in $attempts {
            print "⚠️ The spirits whisper: You already tried that number!"
            continue
        }
        
        $attempts = ($attempts | append $guess)
        
        print $"🔮 You divine: ($guess)"
        
        if $guess == $secret {
            print ""
            print "🎉 ✨ MYSTICAL SUCCESS! ✨ 🎉"
            print $"The crystal reveals its secret: ($secret)"
            print $"Enlightenment achieved in ($attempts | length) attempts!"
            print $"Your mystical journey: (($attempts | each {|x| $x | into string} | str join ' → '))"
            return true
        }
        
        if $guess < $secret {
            print "🔮 The crystal whispers: 'Seek HIGHER realms...'"
            $choices = ($choices | where $it > $guess)
        } else {
            print "🔮 The ancient spirits murmur: 'Descend to LOWER depths...'"
            $choices = ($choices | where $it < $guess)
        }
        
        print $"🌟 Sacred numbers remaining: (($choices | each {|x| $x | into string} | str join ', '))"
        print ""
    }
    
    print "💀 The crystal's energy fades to shadow..."
    print $"The hidden number was: ($secret)"
    print $"Your valiant attempts: (($attempts | each {|x| $x | into string} | str join ' → '))"
    return false
}

# Play loop
loop {
    let won = (game)
    print ""
    
    let play_again = (["Yes", "No"] | input list)
    if $play_again == "No" {
        break
    }
    clear
}

print "🌙 Thanks for consulting the Crystal Oracle! 🌙"