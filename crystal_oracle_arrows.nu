#!/usr/bin/env nu

# Crystal Oracle with Arrow Navigation using input list
print "🔮 Welcome to the Crystal Oracle! 🔮"
print "Navigate with ↑/↓ arrows, select with Enter"
print ""

# Main game logic
def crystal_game [] {
    clear
    let secret = (random int 1..10)
    mut available_numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
    mut guess_history = []
    let max_attempts = 6
    
    print "🔮 Welcome to the Crystal Oracle! 🔮"
    print "Navigate with ↑/↓ arrows, select with Enter"
    print ""
    
    for attempt in 1..$max_attempts {
        print $"🌟 Attempt ($attempt)/($max_attempts) - Choose your mystical number:"
        print $"✨ Sacred numbers remaining: (($available_numbers | each {|x| $x | into string} | str join ', '))"
        print ""
        
        let guess = ($available_numbers | input list)
        
        $guess_history = ($guess_history | append $guess)
        
        print $"🔮 You divine the number: (ansi yellow_bold)($guess)(ansi reset)"
        print ""
        
        if $guess == $secret {
            print "🎉 ✨ MYSTICAL TRIUMPH! ✨ 🎉"
            print ""
            print $"The crystal reveals its truth: (ansi green_bold)($secret)(ansi reset)"
            print $"Enlightenment achieved in ($attempt) sacred attempts!"
            print $"Your mystical journey: (($guess_history | each {|x| $x | into string} | str join ' → '))"
            print ""
            return true
        }
        
        # Provide guidance and filter choices
        if $guess < $secret {
            print $"🔮 The crystal whispers: '(ansi purple_bold)Seek higher realms...(ansi reset)'"
            $available_numbers = ($available_numbers | where $it > $guess)
        } else {
            print $"🔮 The ancient spirits murmur: '(ansi purple_bold)Descend to lower depths...(ansi reset)'"
            $available_numbers = ($available_numbers | where $it < $guess)
        }
        
        print ""
    }
    
    # Game over
    print "💀 The crystal's power wanes..."
    print $"The hidden number was: (ansi red_bold)($secret)(ansi reset)"
    print $"Your noble attempts: (($guess_history | each {|x| $x | into string} | str join ' → '))"
    print ""
    return false
}

# Game loop with replay option
loop {
    let victory = (crystal_game)
    
    if $victory {
        print "🌟 The crystal bestows its blessing upon your wisdom! 🌟"
    } else {
        print "🌙 The mysteries deepen, but knowledge grows with each attempt... 🌙"
    }
    
    print ""
    let continue_playing = (["Begin New Divination", "Exit to Mortal Realm"] | input list)
    
    if $continue_playing == "Exit to Mortal Realm" {
        break
    }
    clear
}

print "🌙 The Crystal Oracle fades into the ethereal mists... 🌙"
print "Thank you for your mystical consultation!"
print ""