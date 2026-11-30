# Runs AS + AT a bobber that just landed in lava: may this player fish here?
scoreboard players set #lok fishpack.tmp 0
scoreboard players set #lure fishpack.tmp 0
execute on origin run function fishpack:lava/owner_check
execute unless score #lok fishpack.tmp matches 1 run return run tag @s add fishpack.lava_no
tag @s add fishpack.lava_hook
scoreboard players operation @s fishpack.lava_l = #lure fishpack.tmp
data modify entity @s NoGravity set value 1b
function fishpack:lava/float
function fishpack:lava/new_wait
particle minecraft:smoke ~ ~0.3 ~ 0.1 0.1 0.1 0.02 6
playsound minecraft:block.lava.extinguish neutral @a ~ ~ ~ 0.4 1.6
