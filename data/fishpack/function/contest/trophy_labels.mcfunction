# Every second: remove trophy labels whose frame is gone or no longer holds a trophy (only labels are checked)
execute as @e[type=minecraft:text_display,tag=fishpack.lbl_floor] at @s positioned ~ ~-1.75 ~ unless entity @e[type=#fishpack:item_frames,distance=..0.3,nbt={Item:{components:{"minecraft:custom_data":{fishpack_trophy:1b}}}}] run kill @s
execute as @e[type=minecraft:text_display,tag=fishpack.lbl_ceiling] at @s positioned ~ ~1.75 ~ unless entity @e[type=#fishpack:item_frames,distance=..0.3,nbt={Item:{components:{"minecraft:custom_data":{fishpack_trophy:1b}}}}] run kill @s
execute as @e[type=minecraft:text_display,tag=fishpack.lbl_wall] at @s positioned ^ ^-0.95 ^-0.25 unless entity @e[type=#fishpack:item_frames,distance=..0.3,nbt={Item:{components:{"minecraft:custom_data":{fishpack_trophy:1b}}}}] run kill @s
# Labels from older versions
kill @e[type=minecraft:text_display,tag=fishpack.trophy_label,tag=!fishpack.lbl_floor,tag=!fishpack.lbl_ceiling,tag=!fishpack.lbl_wall]
