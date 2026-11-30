# Runs AS + AT a lava bobber: the fish got away, wait for the next one
tag @s remove fishpack.lava_bite
particle minecraft:smoke ~ ~0.2 ~ 0.15 0.1 0.15 0.01 5
function fishpack:lava/new_wait
