# Runs AS + AT a lava bobber: float at the lava surface (dipped under while a fish bites)
data modify entity @s Motion set value [0.0d,0.0d,0.0d]
execute if block ~ ~1 ~ minecraft:lava run return run tp @s ~ ~1 ~
execute if entity @s[tag=fishpack.lava_bite] align y run return run tp @s ~ ~0.5 ~
execute align y run tp @s ~ ~0.85 ~
