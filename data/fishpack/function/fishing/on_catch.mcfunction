# Revoke so the advancement can fire again next catch
advancement revoke @s only fishpack:fishing/catch

# Safety: initialise if missing (e.g. player joined after load)
execute unless entity @s[tag=fishpack.init] run function fishpack:fishing/init_player

# XP gain = 15 + current level
scoreboard players set @s fishpack.catch_xp 15
scoreboard players operation @s fishpack.catch_xp += @s fishpack.level
scoreboard players operation @s fishpack.xp += @s fishpack.catch_xp

# Feedback
function fishpack:fishing/show_catch_message

# Refresh Luck effect based on level
function fishpack:fishing/apply_luck

# Check for level-up (skip if already max)
execute unless score @s fishpack.level matches 99 run function fishpack:fishing/check_level_up
