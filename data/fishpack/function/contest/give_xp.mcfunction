# Runs AS a player: contest reward of $(xp) fishing XP, with level-ups
$scoreboard players add @s fishpack.xp $(xp)
$tellraw @s ["",{"text":"  +$(xp) fishing XP","color":"green","bold":true},{"text":" for the contest","color":"green"}]
execute unless score @s fishpack.level matches 99 run function fishpack:fishing/check_level_up
