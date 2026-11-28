# Runs AS a player during a contest; #pts fishpack.tmp holds the points for this catch
scoreboard players operation @s fishpack.contest += #pts fishpack.tmp
tellraw @s ["",{"text":"  +","color":"gold"},{"score":{"name":"#pts","objective":"fishpack.tmp"},"color":"gold","bold":true},{"text":" contest points (total ","color":"gold"},{"score":{"name":"@s","objective":"fishpack.contest"},"color":"yellow"},{"text":")","color":"gold"}]
