# Permanent Luck attribute modifier based on fishing level.
# Fishing loot reads the player's luck when the rod is reeled in, so this boosts the catch itself.
# Weights per point of luck: junk -2, treasure +2, fish -1. Kept modest: Luck of the Sea adds up to +3 on top.
attribute @s minecraft:luck modifier remove fishpack:fishing_level
execute if score @s fishpack.level matches 1..24 run attribute @s minecraft:luck modifier add fishpack:fishing_level 1 add_value
execute if score @s fishpack.level matches 25..49 run attribute @s minecraft:luck modifier add fishpack:fishing_level 2 add_value
execute if score @s fishpack.level matches 50..74 run attribute @s minecraft:luck modifier add fishpack:fishing_level 3 add_value
execute if score @s fishpack.level matches 75.. run attribute @s minecraft:luck modifier add fishpack:fishing_level 4 add_value
