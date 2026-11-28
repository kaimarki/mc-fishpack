# Runs AS a player who used /trigger fishpack.top: rankings of the players online right now
scoreboard players set @s fishpack.top 0
tag @s add fishpack.viewer

# Contest ranking key: wins*10000 + 2nd*100 + 3rd (ties on wins go to more 2nd places, then 3rd)
execute as @a run function fishpack:top/copy_wins
execute as @a run function fishpack:top/rank_key
tellraw @s ["",{"text":"[FishPack] ","color":"aqua"},{"text":"Contest champions (online)","color":"gold","bold":true}]
scoreboard players set #i fishpack.tmp 0
function fishpack:top/step
execute if score #i fishpack.tmp matches 0 run tellraw @s {"text":"  Nobody online has placed in a fishing contest yet.","color":"gray","italic":true}
tag @a remove fishpack.ranked

# Trophy fish of everyone online who has caught one
tellraw @s ["",{"text":"[FishPack] ","color":"aqua"},{"text":"Biggest trophy fish (online)","color":"gold","bold":true}]
scoreboard players set #rows fishpack.tmp 0
execute as @a if function fishpack:top/has_trophy run function fishpack:top/trophy_row
execute if score #rows fishpack.tmp matches 0 run tellraw @s {"text":"  Nobody online has caught a trophy fish yet.","color":"gray","italic":true}

tag @s remove fishpack.viewer
