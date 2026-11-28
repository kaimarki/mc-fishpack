# Last 10 seconds: big number in the middle of the screen
scoreboard players operation #sec fishpack.cstate = #ticks fishpack.cstate
scoreboard players operation #sec fishpack.cstate /= #20 fishpack.const
title @a times 0 25 0
title @a subtitle ""
title @a title {"score":{"name":"#sec","objective":"fishpack.cstate"},"color":"red","bold":true}
execute as @a at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 1 1.5
