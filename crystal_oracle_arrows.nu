#!/usr/bin/env nu

# Crystal Oracle with True Arrow Navigation
print "🔮 Welcome to the Crystal Oracle! 🔮"
print "Navigate with ↑/↓ arrows, select with Enter"
print ""

# Function to clear screen and show current selection
def display_choices [choices: list<int>, selected: int, attempt: int, max_attempts: int] {
    # Clear screen and move cursor to top
    print -n $"(ansi cursor_home)(ansi clear_entire_screen)"
    
    print "🔮 Crystal Oracle - Number Divination 🔮"
    print ""
    print $"🌟 Attempt ($attempt)/($max_attempts) - Choose your mystical number:"
    print ""
    
    # Display each choice with highlight for selected
    for i in 0..(($choices | length) - 1) {
        let num = ($choices | get $i)
        if $i == $selected {
            print $"  ► (ansi cyan_bold)($num)(ansi reset) ◄"  # Highlighted selection
        } else {
            print $"    ($num)"
        }
    }
    
    print ""
    print "Use ↑/↓ to navigate, Enter to select, Ctrl+C to exit"
}

# Raw terminal input handling
def get_arrow_selection [choices: list<int>, attempt: int, max_attempts: int] -> int {
    mut selected_idx = 0
    
    # Set terminal to raw mode for immediate key capture
    bash -c "stty raw -echo"
    
    # Display initial menu
    display_choices $choices $selected_idx $attempt $max_attempts
    
    loop {
        # Read single character
        let char = (bash -c "dd bs=1 count=1 2>/dev/null" | into binary)
        let byte = ($char | get 0)
        
        if $byte == 27 { # ESC - start of arrow sequence
            let seq1 = (bash -c "dd bs=1 count=1 2>/dev/null" | into binary | get 0)
            let seq2 = (bash -c "dd bs=1 count=1 2>/dev/null" | into binary | get 0)
            
            if $seq1 == 91 { # '[' 
                if $seq2 == 65 { # Up arrow
                    $selected_idx = if $selected_idx > 0 { $selected_idx - 1 } else { ($choices | length) - 1 }
                    display_choices $choices $selected_idx $attempt $max_attempts
                } else if $seq2 == 66 { # Down arrow  
                    $selected_idx = if $selected_idx < (($choices | length) - 1) { $selected_idx + 1 } else { 0 }
                    display_choices $choices $selected_idx $attempt $max_attempts
                }
            }
        } else if $byte == 13 { # Enter
            # Restore terminal mode
            bash -c "stty sane"
            return ($choices | get $selected_idx)
        } else if $byte == 3 { # Ctrl+C
            # Restore terminal mode and exit
            bash -c "stty sane"
            print "\n🌙 Crystal consultation ended..."
            exit 0
        }
    }
}

# Main game logic
def crystal_game [] {
    let secret = (random int 1..10)
    mut available_numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
    mut guess_history = []
    let max_attempts = 6
    
    for attempt in 1..$max_attempts {
        let guess = (get_arrow_selection $available_numbers $attempt $max_attempts)
        
        # Clear screen for result
        print -n $"(ansi cursor_home)(ansi clear_entire_screen)"
        print "🔮 Crystal Oracle - Number Divination 🔮"
        print ""
        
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
        
        print $"✨ Sacred numbers remaining: (($available_numbers | each {|x| $x | into string} | str join ', '))"
        print ""
        print "Press any key to continue..."
        
        # Wait for keypress
        bash -c "stty raw -echo; dd bs=1 count=1 2>/dev/null; stty sane" | ignore
    }
    
    # Game over
    print -n $"(ansi cursor_home)(ansi clear_entire_screen)"
    print "🔮 Crystal Oracle - Number Divination 🔮"
    print ""
    print "💀 The crystal's power wanes..."
    print $"The hidden number was: (ansi red_bold)($secret)(ansi reset)"
    print $"Your noble attempts: (($guess_history | each {|x| $x | into string} | str join ' → '))"
    print ""
    return false
}

# Game loop with replay option
def main_menu [] -> bool {
    print -n $"(ansi cursor_home)(ansi clear_entire_screen)"
    print "🔮 Crystal Oracle - Main Sanctum 🔮"
    print ""
    print "  1) Begin New Divination"
    print "  2) Exit to Mortal Realm"
    print ""
    
    loop {
        let choice = (input "Select your path: ")
        match $choice {
            "1" => { return true }
            "2" => { return false }
            _ => { print "Choose 1 or 2, seeker..." }
        }
    }
}

# Main execution
print -n $"(ansi cursor_home)(ansi clear_entire_screen)"  # Clear screen initially

loop {
    if (main_menu) {
        let victory = (crystal_game)
        
        if $victory {
            print "🌟 The crystal bestows its blessing upon your wisdom! 🌟"
        } else {
            print "🌙 The mysteries deepen, but knowledge grows with each attempt... 🌙"
        }
        
        print ""
        print "Press any key to return to the sanctum..."
        bash -c "stty raw -echo; dd bs=1 count=1 2>/dev/null; stty sane" | ignore
        
    } else {
        break
    }
}

print -n $"(ansi cursor_home)(ansi clear_entire_screen)"
print "🌙 The Crystal Oracle fades into the ethereal mists... 🌙"
print "Thank you for your mystical consultation!"
print ""