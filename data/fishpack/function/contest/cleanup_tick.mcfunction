# Counts down after a contest (or hall_of_fame): round points -> Hall of Fame at 300 -> hide at 0
scoreboard players remove #cleanup fishpack.cstate 1
execute if score #cleanup fishpack.cstate matches 300 run scoreboard objectives setdisplay sidebar fishpack.wins_1
execute if score #cleanup fishpack.cstate matches 0 run scoreboard objectives setdisplay sidebar
