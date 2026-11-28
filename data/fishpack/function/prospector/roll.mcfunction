# Runs AS a player who caught something with a Prospector rod
execute if score #pocean fishpack.tmp matches 0 run return run tellraw @s ["",{"text":"[FishPack] ","color":"aqua"},{"text":"Prospector only works in the ocean ","color":"gray"},{"text":"(30+ blocks of water under the hook)","color":"dark_gray"}]
execute if score #pdepth fishpack.tmp matches ..29 run return run tellraw @s ["",{"text":"[FishPack] ","color":"aqua"},{"text":"Too shallow for Prospector ","color":"gray"},{"text":"(","color":"dark_gray"},{"score":{"name":"#pdepth","objective":"fishpack.tmp"},"color":"yellow"},{"text":"/30 blocks)","color":"dark_gray"}]
execute store result score #proll fishpack.tmp run random value 1..100
execute if score #prosp fishpack.tmp matches 1 if score #proll fishpack.tmp matches 1..15 run function fishpack:prospector/found {tier:1}
execute if score #prosp fishpack.tmp matches 2 if score #proll fishpack.tmp matches 1..25 run function fishpack:prospector/found {tier:2}
execute if score #prosp fishpack.tmp matches 3 if score #proll fishpack.tmp matches 1..35 run function fishpack:prospector/found {tier:3}
