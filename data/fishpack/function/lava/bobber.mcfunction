# Runs AS + AT a fishing bobber inside lava (vanilla only fishes in water, so the datapack runs the lava fishing)
execute unless entity @s[tag=fishpack.lava_hook] run return run function fishpack:lava/start
function fishpack:lava/float
scoreboard players remove @s fishpack.lava_t 1

# Bubbling lava while waiting, then a fish approaching (flames closing in)
execute store result score #lr fishpack.tmp run random value 1..12
execute if score #lr fishpack.tmp matches 1 run particle minecraft:lava ~ ~0.1 ~ 0.1 0 0.1 0 1
execute if score @s fishpack.lava_t matches 21..60 run particle minecraft:small_flame ~ ~0.15 ~ 0.9 0 0.9 0 2
execute if score @s fishpack.lava_t matches 1..20 run particle minecraft:flame ~ ~0.15 ~ 0.35 0 0.35 0.01 3

execute if score @s fishpack.lava_t matches 0 run function fishpack:lava/bite
execute if score @s fishpack.lava_t matches ..-30 run function fishpack:lava/escape
