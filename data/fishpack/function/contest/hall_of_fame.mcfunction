# /function fishpack:contest/hall_of_fame - show all-time contest wins on everyone's sidebar for 15 s
execute if score #active fishpack.cstate matches 1 run return run tellraw @s {"text":"[FishPack] Not during a contest.","color":"red"}
scoreboard objectives setdisplay sidebar fishpack.wins_1
scoreboard players set #cleanup fishpack.cstate 300
tellraw @a ["",{"text":"[FishPack] ","color":"aqua"},{"text":"Fishing contest Hall of Fame is on the sidebar.","color":"gold"}]
