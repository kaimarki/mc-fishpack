# Runs AS the fisherman villager
execute as @e[type=minecraft:item,distance=..2,limit=1,nbt={Item:{id:"minecraft:fire_charge"}}] run kill @s

# Kill the linked chest-anchor marker
execute store result score #fm_id fishpack.tmp run scoreboard players get @s fishpack.link_id
execute as @e[type=minecraft:marker,tag=fishpack.chest_anchor] if score @s fishpack.link_id = #fm_id fishpack.tmp run kill @s

tellraw @a[distance=..16] ["",{"text":"[FishPack] ","color":"aqua"},{"text":"The Fisherman has departed.","color":"gray","italic":true}]
particle minecraft:poof ~ ~1 ~ 0.4 0.5 0.4 0.05 30
playsound minecraft:entity.villager.death neutral @a[distance=..16] ~ ~ ~ 0.8 1
kill @s
