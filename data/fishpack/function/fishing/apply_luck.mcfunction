# Apply Luck status effect based on fishing level.
# Luck attribute increases treasure odds in fishing loot tables.
# Duration 600 ticks (30 s) — refreshes naturally as the player fishes.
# Level 0: no effect (vanilla 10 % treasure)
execute if score @s fishpack.level matches 1..9 run effect give @s minecraft:luck 30 0 true
execute if score @s fishpack.level matches 10..24 run effect give @s minecraft:luck 30 2 true
execute if score @s fishpack.level matches 25..49 run effect give @s minecraft:luck 30 4 true
execute if score @s fishpack.level matches 50..74 run effect give @s minecraft:luck 30 7 true
execute if score @s fishpack.level matches 75..99 run effect give @s minecraft:luck 30 11 true
