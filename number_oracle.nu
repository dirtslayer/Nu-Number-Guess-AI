#!/usr/bin/env nu

# Crystal Oracle - Number Guessing Game in Nushell with Arrow Key Selection
print "🔮 Welcome to the Crystal Oracle! 🔮"
print "The mystical crystal holds a number between 1 and 10..."
print "Select from the numbered menu options"
print ""

# Function to display numbered menu
def show_menu [choices: list<int>] {
    print "🔍 Select your mystical choice:"
    
    for i in 0..(($choices | length) - 1) {
        let num = ($choices | get $i)
        print $"  ($i + 1)) (ansi cyan_bold)($num)(ansi reset)"
    }
    print ""
}

# Function to get user selection from numbered menu
def get_selection [choices: list<int>] -> int {
    show_menu $choices
    
    loop {
        let selection = (input $"Enter choice (1-(($choices | length))): ")
        
        let choice_num = try {
            $selection | into int
        } catch {
            print "⚠️ Please enter a valid number!"
            continue
        }
        
        if $choice_num >= 1 and $choice_num <= ($choices | length) {
            return ($choices | get ($choice_num - 1))
        } else {
            print $"⚠️ Please choose between 1 and (($choices | length))"
        }
    }
}

# Main game function
def game [] {
    let secret = (random int 1..10)
    mut choices = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
    mut attempts = []
    let max_tries = 6
    
    print $"✨ The crystal energy swirls... Available numbers: (($choices | each {|x| $x | into string} | str join ', '))"
    print ""
    
    for try in 1..$max_tries {
        print $"🌟 Attempt ($try)/($max_tries)"
        
        let guess = (get_selection $choices)
        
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
    
    let again = (input "Play again? (y/n): ")
    if not (($again | str downcase) in ["y", "yes"]) {
        break
    }
    print ""
    print "---"
    print ""
}

print "🌙 Thanks for consulting the Crystal Oracle! 🌙"