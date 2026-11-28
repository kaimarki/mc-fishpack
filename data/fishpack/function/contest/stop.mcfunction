# /function fishpack:contest/stop - cancel a running contest (no prizes)
execute unless score #active fishpack.cstate matches 1 run return run tellraw @s {"text":"[FishPack] No fishing contest is running.","color":"red"}
scoreboard players set #active fishpack.cstate 0
scoreboard players set #cleanup fishpack.cstate 0
bossbar remove fishpack:contest
scoreboard objectives setdisplay sidebar
tellraw @a ["",{"text":"[FishPack] ","color":"aqua","bold":true},{"text":"The fishing contest was cancelled.","color":"gray"}]
