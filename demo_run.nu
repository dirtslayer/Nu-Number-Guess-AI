# Demo script to show how the game works
print "🔮 Crystal Oracle Demo Run 🔮"
print ""

let target = 7
mut remaining = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
mut guesses = []

print $"Secret number (for demo): ($target)"
print $"Starting choices: ($remaining | str join ', ')"
print ""

# Simulate game progression
let demo_guesses = [3, 9, 5, 7]

for guess in $demo_guesses {
    $guesses = ($guesses | append $guess)
    print $"Guess: ($guess)"
    
    if $guess == $target {
        print "🎉 SUCCESS! Found the number!"
        print $"Journey: ($guesses | str join ' → ')"
        break
    } else if $guess < $target {
        print "🔮 HIGHER..."
        $remaining = ($remaining | where $it > $guess)
    } else {
        print "🔮 LOWER..."
        $remaining = ($remaining | where $it < $guess)
    }
    
    print $"Remaining: ($remaining | str join ', ')"
    print ""
}