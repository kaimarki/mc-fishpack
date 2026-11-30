# Runs AS a player who just put a trophy into an item frame (advancement trigger, no polling)
advancement revoke @s only fishpack:contest/trophy_framed
execute at @s as @e[type=#fishpack:item_frames,distance=..8] if items entity @s contents *[minecraft:custom_data~{fishpack_trophy:1b}] run function fishpack:contest/trophy_frame
