# Runs AT a container: insert one catch for the Fisherman's level (#fm_level fishpack.tmp)
execute if score #fm_level fishpack.tmp matches 1 run loot insert ~ ~ ~ loot fishpack:fisherman/catch_t1
execute if score #fm_level fishpack.tmp matches 2 run loot insert ~ ~ ~ loot fishpack:fisherman/catch_t2
execute if score #fm_level fishpack.tmp matches 3 run loot insert ~ ~ ~ loot fishpack:fisherman/catch_t3
return 1
