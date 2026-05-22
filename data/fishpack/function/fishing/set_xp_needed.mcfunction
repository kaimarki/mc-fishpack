# xp_needed = (level + 1) * 50
scoreboard players operation @s fishpack.xp_needed = @s fishpack.level
scoreboard players add @s fishpack.xp_needed 1
scoreboard players operation @s fishpack.xp_needed *= #50 fishpack.const

# Level 99 is max — set an unreachable threshold so the bar freezes
execute if score @s fishpack.level matches 99 run scoreboard players set @s fishpack.xp_needed 2147483647
