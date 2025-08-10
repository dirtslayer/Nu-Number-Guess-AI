# Simple test of Nushell functionality
print "Testing Nushell..."

let numbers = [1, 2, 3, 4, 5]
print $"Numbers: ($numbers | str join ', ')"

let target = 3
print $"Target: ($target)"

let filtered = ($numbers | where $it > $target)
print $"Numbers greater than target: ($filtered | str join ', ')"