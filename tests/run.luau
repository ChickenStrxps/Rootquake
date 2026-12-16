local compiler = require("@lune/luau")
compiler.load(require("@lune/fs").readFile("src/Main.server.luau"))
local rules = require("../src/Rules")
local cost = 5
for n = 0, 100 do
    local left, earned = rules.bank(n)
    assert(left >= 0 and left + earned * cost == n)
    assert(earned == (n >= cost and 1 or 0))
end
for i=1,100 do
    local turn, gain, bloom = rules.dig(i-1, i%2==0)
    assert(turn==i and gain==(i%2==0 and 1 or 0) and bloom==(i%4==0))
end
assert(rules.ore(1,1) and not rules.ore(2,1))
print("Rules passed")
