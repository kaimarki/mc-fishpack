# Runs every tick while a contest is active
scoreboard players remove #ticks fishpack.cstate 1
execute store result bossbar fishpack:contest value run scoreboard players get #ticks fishpack.cstate
bossbar set fishpack:contest players @a

# Once a second: timer text, warnings and the final countdown
scoreboard players operation #mod fishpack.cstate = #ticks fishpack.cstate
scoreboard players operation #mod fishpack.cstate %= #20 fishpack.const
execute if score #mod fishpack.cstate matches 0 run function fishpack:contest/update_bar
execute if score #ticks fishpack.cstate matches 1200 run tellraw @a ["",{"text":"[FishPack] ","color":"aqua"},{"text":"1 minute left in the fishing contest!","color":"yellow","bold":true}]
execute if score #ticks fishpack.cstate matches 1200 as @a at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 1 1
execute if score #ticks fishpack.cstate matches 20..200 if score #mod fishpack.cstate matches 0 run function fishpack:contest/countdown

execute if score #ticks fishpack.cstate matches ..0 run function fishpack:contest/finish
