# Runs AS player, POSITIONED AT the chest block
# If this chest already has a linked marker, stop scanning and inform player (no contract consumed)
execute if entity @e[type=minecraft:marker,tag=fishpack.chest_anchor,distance=..1.5] run scoreboard players set #found fishpack.tmp 1
execute if entity @e[type=minecraft:marker,tag=fishpack.chest_anchor,distance=..1.5] run tellraw @s {"text":"[FishPack] This chest already has a linked Fisherman!","color":"red"}
execute if entity @e[type=minecraft:marker,tag=fishpack.chest_anchor,distance=..1.5] run return 0

# Signal success to contract_on_chest so it stops scanning
scoreboard players set #found fishpack.tmp 1

# Generate a new unique link ID
scoreboard players add #next_id fishpack.next_id 1

# Spawn chest-anchor marker at the chest block
summon minecraft:marker ~ ~ ~ {Tags:["fishpack.chest_anchor","fishpack.new_marker"]}
execute as @e[type=minecraft:marker,tag=fishpack.new_marker] run scoreboard players operation @s fishpack.link_id = #next_id fishpack.next_id
tag @e[tag=fishpack.new_marker] remove fishpack.new_marker

# Spawn fisherman 2 blocks above the chest
summon minecraft:villager ~ ~2 ~ {CustomName:{text:"Fisherman [Lv.1]",color:"gold",bold:1b},CustomNameVisible:1b,NoAI:1b,Invulnerable:1b,Silent:1b,Tags:["fishpack.fisherman","fishpack.new_fm"],VillagerData:{type:"minecraft:plains",profession:"minecraft:none",level:2},PersistenceRequired:1b}
execute as @e[type=minecraft:villager,tag=fishpack.new_fm] run scoreboard players set @s fishpack.fm_level 1
execute as @e[type=minecraft:villager,tag=fishpack.new_fm] run scoreboard players set @s fishpack.fm_tick 0
execute as @e[type=minecraft:villager,tag=fishpack.new_fm] run scoreboard players operation @s fishpack.link_id = #next_id fishpack.next_id
tag @e[tag=fishpack.new_fm] remove fishpack.new_fm

# Consume the contract
clear @s minecraft:knowledge_book 1

tellraw @a[distance=..24] ["",{"text":"[FishPack] ","color":"aqua"},{"text":"A Fisherman has been linked to this chest! He catches every 60 s. Drop a Fire Charge on him to dismiss.","color":"green"}]
playsound minecraft:entity.villager.ambient neutral @a[distance=..24] ~ ~ ~ 1 1
