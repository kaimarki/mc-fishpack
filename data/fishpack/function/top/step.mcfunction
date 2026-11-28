# Prints the next-best online player, up to 10 lines
scoreboard players set #max fishpack.tmp 0
execute as @a[tag=!fishpack.ranked] run scoreboard players operation #max fishpack.tmp > @s fishpack.rank
execute if score #max fishpack.tmp matches ..0 run return 0
scoreboard players add #i fishpack.tmp 1

execute as @a[tag=!fishpack.ranked] if score @s fishpack.rank = #max fishpack.tmp run tag @s add fishpack.rank_eq
tag @a[tag=fishpack.rank_eq,limit=1] add fishpack.rank_cur
tag @a remove fishpack.rank_eq
tellraw @a[tag=fishpack.viewer] ["",{"text":"  "},{"score":{"name":"#i","objective":"fishpack.tmp"},"color":"gray"},{"text":". ","color":"gray"},{"selector":"@a[tag=fishpack.rank_cur]"},{"text":"  "},{"score":{"name":"@a[tag=fishpack.rank_cur]","objective":"fishpack.show1"},"color":"gold","bold":true},{"text":" wins","color":"gold"},{"text":"  (2nd ","color":"gray"},{"score":{"name":"@a[tag=fishpack.rank_cur]","objective":"fishpack.show2"},"color":"white"},{"text":", 3rd ","color":"gray"},{"score":{"name":"@a[tag=fishpack.rank_cur]","objective":"fishpack.show3"},"color":"#cd7f32"},{"text":")","color":"gray"}]
tag @a[tag=fishpack.rank_cur] add fishpack.ranked
tag @a remove fishpack.rank_cur

execute if score #i fishpack.tmp matches ..9 run function fishpack:top/step
