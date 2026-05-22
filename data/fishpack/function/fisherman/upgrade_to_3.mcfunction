# Runs AS the fisherman villager
# Consume the badge (Echo Shard)
execute as @e[type=minecraft:item,distance=..2,limit=1,nbt={Item:{id:"minecraft:echo_shard"}}] run kill @s

scoreboard players set @s fishpack.fm_level 3
scoreboard players set @s fishpack.fm_tick 0
data modify entity @s CustomName set value {text:"Fisherman [Lv.3]",color:"aqua",bold:1b}

tellraw @a[distance=..16] ["",{"text":"[FishPack] ","color":"aqua"},{"text":"The Fisherman levelled up to ","color":"white"},{"text":"Level 3 (MAX)","color":"gold","bold":true},{"text":"! He now catches fish every 20 s.","color":"white"}]
particle minecraft:happy_villager ~ ~1 ~ 0.8 0.8 0.8 0.01 40
playsound minecraft:ui.toast.challenge_complete master @a[distance=..16] ~ ~ ~ 0.6 1
