# Every 10 ticks: trophies in item frames get the model for the frame's direction, so the cup stands upright
execute as @e[type=#fishpack:item_frames] if items entity @s contents *[minecraft:custom_data~{fishpack_trophy:1b}] run function fishpack:contest/trophy_frame
