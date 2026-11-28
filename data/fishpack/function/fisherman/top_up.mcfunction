# Runs AT a full container (no empty slots). Inserts a catch and returns 1 if anything merged into an existing stack.
# loot insert drops the part that does not fit, so compare the item total before and after.
execute store result score #before fishpack.tmp if items block ~ ~ ~ container.* *
function fishpack:fisherman/insert_catch
execute store result score #after fishpack.tmp if items block ~ ~ ~ container.* *
execute if score #after fishpack.tmp > #before fishpack.tmp run return 1
return 0
