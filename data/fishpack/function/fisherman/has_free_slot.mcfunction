# Runs AT a container. Returns 1 if at least one slot is empty.
execute store result score #slots fishpack.tmp run data get block ~ ~ ~ Items
execute if score #slots fishpack.tmp matches ..26 run return 1
return 0
