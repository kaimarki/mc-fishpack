# Runs AS the badge item. Consume one, upgrade the tagged fisherman.
item modify entity @s contents {function:"minecraft:set_count",count:-1,add:true}
execute as @e[type=minecraft:villager,tag=fishpack.this,limit=1] at @s run function fishpack:fisherman/upgrade_to_3
