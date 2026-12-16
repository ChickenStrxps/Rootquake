local Rules = {}
function Rules.bank(count)
    if count < 5 then return count, 0 end
    return count - 5, 1
end
function Rules.dig(turn, amber)
    return turn + 1, amber and 1 or 0, (turn + 1) % 4 == 0
end
function Rules.ore(x, y)
    return (x + 2*y) % 3 == 0
end
return Rules
