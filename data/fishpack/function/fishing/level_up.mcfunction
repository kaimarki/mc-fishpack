# Subtract the threshold and increment level (guard: max 99)
scoreboard players operation @s fishpack.xp -= @s fishpack.xp_needed
execute if score @s fishpack.level matches ..98 run scoreboard players add @s fishpack.level 1

# Recompute threshold for the new level
function fishpack:fishing/set_xp_needed

# Celebrate
function fishpack:fishing/show_level_up_message

# Update nametag level and colour
function fishpack:fishing/update_team

# Refresh Luck now that level changed
function fishpack:fishing/apply_luck

# Handle overflow XP (multiple levels in one catch)
execute if score @s fishpack.level matches ..98 if score @s fishpack.xp >= @s fishpack.xp_needed run function fishpack:fishing/level_up
