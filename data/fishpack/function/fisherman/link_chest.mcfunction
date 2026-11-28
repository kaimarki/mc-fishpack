# Runs AS the contract item entity, POSITIONED AT the centre of the container block below it.
# The Fisherman always stands directly on top of his container, so no link IDs are needed.

# Already has a Fisherman? Do nothing.
execute positioned ~-0.5 ~1 ~-0.5 if entity @e[type=minecraft:villager,tag=fishpack.fisherman,dx=0,dy=0,dz=0] run return 0

summon minecraft:villager ~ ~1 ~ {CustomName:{text:"Fisherman [Lv.1]",color:"gold",bold:1b},CustomNameVisible:1b,NoAI:1b,Invulnerable:1b,Silent:1b,Tags:["fishpack.fisherman","fishpack.new_fm"],VillagerData:{type:"minecraft:plains",profession:"minecraft:fisherman",level:1},Offers:{Recipes:[]},PersistenceRequired:1b}
execute as @e[type=minecraft:villager,tag=fishpack.new_fm] run scoreboard players set @s fishpack.fm_level 1
execute as @e[type=minecraft:villager,tag=fishpack.new_fm] run scoreboard players set @s fishpack.fm_tick 0
tag @e[type=minecraft:villager,tag=fishpack.new_fm] remove fishpack.new_fm

# Consume ONE contract from the dropped stack
item modify entity @s contents {type:"minecraft:set_count",count:-1,add:true}

tellraw @a[distance=..24] ["",{"text":"[FishPack] ","color":"aqua"},{"text":"A Fisherman has been linked to this container! He catches every 60 s. Drop a Fire Charge on him to dismiss.","color":"green"}]
playsound minecraft:entity.villager.ambient neutral @a[distance=..24] ~ ~ ~ 1 1
function fishpack:fisherman/biome_hint
execute positioned ~ ~1 ~ unless function fishpack:fisherman/has_water run tellraw @a[distance=..24] ["",{"text":"[FishPack] ","color":"aqua"},{"text":"There is not enough water here! ","color":"red","bold":true},{"text":"He needs at least 9 water blocks within 3 blocks of the chest (at chest level or one below).","color":"white"}]
