# Runs AS + AT a player whose lava bobber has a bite.
# Vanilla doesn't count reeling in as a rod use, so: if their biting bobber is gone and they still hold the rod, they reeled in.
tag @s add fishpack.me
scoreboard players set #lhook fishpack.tmp 0
execute as @e[type=minecraft:fishing_bobber,tag=fishpack.lava_bite] on origin if entity @s[tag=fishpack.me] run scoreboard players set #lhook fishpack.tmp 1
tag @s remove fishpack.me
execute if score #lhook fishpack.tmp matches 0 if items entity @s weapon.* *[minecraft:custom_data~{fishpack_dragon:1b}] run return run function fishpack:lava/catch
execute if score #lhook fishpack.tmp matches 0 if items entity @s weapon.* *[minecraft:custom_data~{fishpack_elder:1b}] run return run function fishpack:lava/catch
execute if score #lhook fishpack.tmp matches 0 run return run tag @s remove fishpack.lava_bite
scoreboard players remove @s fishpack.lava_w 1
execute unless score @s fishpack.lava_w matches 1.. run tag @s remove fishpack.lava_bite
