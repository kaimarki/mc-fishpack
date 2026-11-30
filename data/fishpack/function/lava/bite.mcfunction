# Runs AS + AT a lava bobber: a fish bites. The owner has 30 ticks to reel in.
tag @s add fishpack.lava_bite
function fishpack:lava/float
particle minecraft:lava ~ ~0.2 ~ 0.2 0.1 0.2 0 8
particle minecraft:flame ~ ~0.2 ~ 0.2 0.3 0.2 0.04 14
playsound minecraft:block.lava.pop neutral @a ~ ~ ~ 1.5 0.7
playsound minecraft:entity.fishing_bobber.splash neutral @a ~ ~ ~ 0.5 0.6
execute on origin run tag @s add fishpack.lava_bite
execute on origin run scoreboard players set @s fishpack.lava_w 30
