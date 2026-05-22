# Runs AS the fisherman villager
# Consume the badge (Heart of the Sea)
execute as @e[type=minecraft:item,distance=..2,limit=1,nbt={Item:{id:"minecraft:heart_of_the_sea"}}] run kill @s

scoreboard players set @s fishpack.fm_level 2
scoreboard players set @s fishpack.fm_tick 0
data modify entity @s CustomName set value {text:"Fisherman [Lv.2]",color:"green",bold:1b}

tellraw @a[distance=..16] ["",{"text":"[FishPack] ","color":"aqua"},{"text":"The Fisherman levelled up to ","color":"white"},{"text":"Level 2","color":"green","bold":true},{"text":"! He now catches fish every 40 s.","color":"white"}]
particle minecraft:happy_villager ~ ~1 ~ 0.6 0.6 0.6 0.01 25
playsound minecraft:entity.villager.celebrate neutral @a[distance=..16] ~ ~ ~ 1 1
