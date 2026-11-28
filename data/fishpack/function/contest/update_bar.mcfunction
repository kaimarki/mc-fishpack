# Bossbar text "Fishing Contest - m:ss"
scoreboard players operation #sec fishpack.cstate = #ticks fishpack.cstate
scoreboard players operation #sec fishpack.cstate /= #20 fishpack.const
scoreboard players operation #m fishpack.cstate = #sec fishpack.cstate
scoreboard players operation #m fishpack.cstate /= #60 fishpack.const
scoreboard players operation #s fishpack.cstate = #sec fishpack.cstate
scoreboard players operation #s fishpack.cstate %= #60 fishpack.const
execute if score #s fishpack.cstate matches 10.. run bossbar set fishpack:contest name ["",{"text":"Fishing Contest  ","color":"gold","bold":true},{"score":{"name":"#m","objective":"fishpack.cstate"},"color":"white"},{"text":":","color":"white"},{"score":{"name":"#s","objective":"fishpack.cstate"},"color":"white"}]
execute if score #s fishpack.cstate matches ..9 run bossbar set fishpack:contest name ["",{"text":"Fishing Contest  ","color":"gold","bold":true},{"score":{"name":"#m","objective":"fishpack.cstate"},"color":"white"},{"text":":0","color":"white"},{"score":{"name":"#s","objective":"fishpack.cstate"},"color":"white"}]
execute if score #ticks fishpack.cstate matches ..1200 run bossbar set fishpack:contest color red
