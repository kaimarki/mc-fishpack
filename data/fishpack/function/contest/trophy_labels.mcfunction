# Every second: remove trophy labels whose frame is gone or no longer holds a trophy (only labels are checked)
execute as @e[type=minecraft:text_display,tag=fishpack.trophy_label] at @s unless entity @e[type=#fishpack:item_frames,distance=..1,nbt={Item:{components:{"minecraft:custom_data":{fishpack_trophy:1b}}}}] run kill @s
