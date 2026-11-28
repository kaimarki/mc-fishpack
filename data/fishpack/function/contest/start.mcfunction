# Usage: /function fishpack:contest/start {minutes:5}
execute if score #active fishpack.cstate matches 1 run return run tellraw @s {"text":"[FishPack] A fishing contest is already running. Stop it with /function fishpack:contest/stop","color":"red"}
$scoreboard players set #ticks fishpack.cstate $(minutes)
execute unless score #ticks fishpack.cstate matches 1..120 run return run tellraw @s {"text":"[FishPack] Contest length must be 1-120 minutes.","color":"red"}
scoreboard players operation #ticks fishpack.cstate *= #1200 fishpack.const
scoreboard players set #active fishpack.cstate 1
scoreboard players set #cleanup fishpack.cstate 0

# Fresh scoreboard for this contest, shown on the sidebar
scoreboard objectives remove fishpack.contest
scoreboard objectives add fishpack.contest dummy {"text":"\ud83c\udfa3 Fishing Contest","color":"gold","bold":true}
scoreboard objectives setdisplay sidebar fishpack.contest
scoreboard players set @a fishpack.contest 0

# Timer bossbar
bossbar remove fishpack:contest
bossbar add fishpack:contest {"text":"Fishing Contest","color":"gold","bold":true}
bossbar set fishpack:contest color yellow
bossbar set fishpack:contest style notched_10
execute store result bossbar fishpack:contest max run scoreboard players get #ticks fishpack.cstate
execute store result bossbar fishpack:contest value run scoreboard players get #ticks fishpack.cstate
bossbar set fishpack:contest players @a
function fishpack:contest/update_bar

title @a times 10 60 20
title @a title {"text":"Fishing Contest","color":"gold","bold":true}
$title @a subtitle {"text":"$(minutes) min - catch as much as you can!","color":"yellow"}
execute as @a at @s run playsound minecraft:event.raid.horn master @s ~ ~ ~ 0.7 1.2
tellraw @a ["",{"text":"[FishPack] ","color":"aqua","bold":true},{"text":"Fishing contest started! ","color":"gold","bold":true},{"text":"Points: cod/salmon 1, pufferfish 2, tropical fish 3, treasure 3, trophy fish +5. Junk 0.","color":"white"}]
