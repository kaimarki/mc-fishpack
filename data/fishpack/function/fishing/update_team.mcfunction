# Runs AS a player: join the team for their fishing level (team join leaves any previous team)
execute store result storage fishpack:tmp team.level int 1 run scoreboard players get @s fishpack.level
function fishpack:fishing/join_team with storage fishpack:tmp team
