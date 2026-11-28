# Runs AS + AT a player: #elder fishpack.tmp = 1 if they hold an Elder Rod in either hand
scoreboard players set #elder fishpack.tmp 0
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{fishpack_elder:1b}] run scoreboard players set #elder fishpack.tmp 1
execute if items entity @s weapon.offhand *[minecraft:custom_data~{fishpack_elder:1b}] run scoreboard players set #elder fishpack.tmp 1
