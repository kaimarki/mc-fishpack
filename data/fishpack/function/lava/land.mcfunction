# Runs AS + AT a player: give the lava fish, its XP bonus and contest points
$loot give @s loot fishpack:lava/$(id)
$scoreboard players set @s fishpack.catch_bonus $(bonus)
$tellraw @s ["",{"text":"[FishPack] ","color":"aqua"},{"text":"Lava catch: ","color":"gold"},{"text":"$(name)","color":"$(color)","bold":true}]
particle minecraft:flame ~ ~1 ~ 0.3 0.4 0.3 0.03 10
playsound minecraft:item.firecharge.use player @s ~ ~ ~ 0.4 1.6
$scoreboard players set #pts fishpack.tmp $(pts)
execute if score #active fishpack.cstate matches 1 run function fishpack:contest/add_points
