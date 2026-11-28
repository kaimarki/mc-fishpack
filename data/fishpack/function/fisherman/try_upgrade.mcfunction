# Runs AS the fisherman villager. Each line handles at most one item (return run).
tag @s add fishpack.this
execute if score @s fishpack.fm_level matches 1 as @e[type=minecraft:item,distance=..2] if items entity @s contents *[minecraft:custom_data~{fishpack:"badge_t2"}] run return run function fishpack:fisherman/use_badge_t2
execute if score @s fishpack.fm_level matches 2 as @e[type=minecraft:item,distance=..2] if items entity @s contents *[minecraft:custom_data~{fishpack:"badge_t3"}] run return run function fishpack:fisherman/use_badge_t3
execute as @e[type=minecraft:item,distance=..2] if items entity @s contents minecraft:fire_charge run return run function fishpack:fisherman/use_fire_charge
tag @s remove fishpack.this
