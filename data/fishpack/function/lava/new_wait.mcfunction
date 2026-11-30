# Runs AS a lava bobber: 6-24 s until the next bite, 3 s less per Lure level (at least 2 s)
execute store result score @s fishpack.lava_t run random value 120..480
scoreboard players set #lc fishpack.tmp 60
scoreboard players operation #lc fishpack.tmp *= @s fishpack.lava_l
scoreboard players operation @s fishpack.lava_t -= #lc fishpack.tmp
execute if score @s fishpack.lava_t matches ..39 run scoreboard players set @s fishpack.lava_t 40
