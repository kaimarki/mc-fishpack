# Runs AS + AT a Fisherman flagged NO WATER: check again every 5 seconds so the warning clears soon after water is added
scoreboard players operation #m fishpack.tmp = @s fishpack.fm_tick
scoreboard players operation #m fishpack.tmp %= #100 fishpack.const
execute if score #m fishpack.tmp matches 0 if function fishpack:fisherman/has_water run function fishpack:fisherman/clear_no_water
