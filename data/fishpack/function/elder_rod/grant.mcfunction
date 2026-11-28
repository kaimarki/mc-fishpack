# Runs AS a player who reached Fishing Level 90 and has not received the Elder Rod yet
scoreboard players set @s fishpack.elder_rod 1
function fishpack:elder_rod/give
tellraw @a ["",{"text":"[FishPack] ","color":"aqua","bold":true},{"selector":"@s","color":"light_purple"},{"text":" has earned the ","color":"white"},{"text":"Elder Rod","color":"light_purple","bold":true},{"text":"!","color":"white"}]
tellraw @s {"text":"  Unbreakable, Lure III, Luck of the Sea III, 2x trophy fish chance and +5 XP per catch.","color":"gray","italic":true}
playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 1 1
particle minecraft:witch ~ ~1 ~ 0.4 0.8 0.4 0.1 60 normal @a
