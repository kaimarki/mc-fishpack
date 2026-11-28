# Counts down after a contest, then hides the sidebar
scoreboard players remove #cleanup fishpack.cstate 1
execute if score #cleanup fishpack.cstate matches 0 run scoreboard objectives setdisplay sidebar
