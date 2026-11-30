# Runs AS + AT a player whose lava bobber has a bite: reeling in (rod used) now lands the fish
execute if score @s fishpack.rod_use matches 1.. run return run function fishpack:lava/catch
scoreboard players remove @s fishpack.lava_w 1
execute unless score @s fishpack.lava_w matches 1.. run tag @s remove fishpack.lava_bite
