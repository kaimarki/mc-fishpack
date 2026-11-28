# Run this as a player: /function fishpack:fisherman/dismiss_nearest
execute unless entity @e[type=minecraft:villager,tag=fishpack.fisherman] run return run tellraw @s {"text":"[FishPack] No Fisherman found to dismiss.","color":"red"}
execute as @e[type=minecraft:villager,tag=fishpack.fisherman,limit=1,sort=nearest] at @s run function fishpack:fisherman/dismiss
