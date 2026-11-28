# Runs AS the fire charge item. Consume one, dismiss the tagged fisherman.
item modify entity @s contents {function:"minecraft:set_count",count:-1,add:true}
execute as @e[type=minecraft:villager,tag=fishpack.this,limit=1] at @s run function fishpack:fisherman/dismiss
