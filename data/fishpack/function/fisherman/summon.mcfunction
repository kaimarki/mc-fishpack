# Runs AS the dropped contract item entity, AT its location (in water)

# Summon with a temp tag so we can target exactly this new entity
summon minecraft:villager ~ ~ ~ {CustomNameVisible:1b,NoAI:1b,Invulnerable:1b,Silent:1b,Tags:["fishpack.fisherman","fishpack.new"],VillagerData:{type:"minecraft:plains",profession:"minecraft:fisherman",level:2},PersistenceRequired:1b,Offers:{Recipes:[]}}

# Initialise scores on the new fisherman BEFORE killing the contract item
execute as @e[type=minecraft:villager,tag=fishpack.new] run scoreboard players set @s fishpack.fm_level 1
execute as @e[type=minecraft:villager,tag=fishpack.new] run scoreboard players set @s fishpack.fm_tick 0

# Set colored name via data modify (more reliable than embedding JSON in summon NBT)
execute as @e[type=minecraft:villager,tag=fishpack.new] run data modify entity @s CustomName set value '{"text":"Fisherman","color":"gold","bold":true,"extra":[{"text":" [Lv.1]","color":"yellow","bold":false}]}'

# Remove temp tag
tag @e[tag=fishpack.new] remove fishpack.new

# Now kill the contract item
kill @s

tellraw @a[distance=..24] ["",{"text":"[FishPack] ","color":"aqua"},{"text":"A Fisherman has appeared! He catches fish every 60 s. Drop a Fire Charge on him to dismiss.","color":"green"}]
playsound minecraft:entity.villager.ambient neutral @a[distance=..24] ~ ~ ~ 1 1
