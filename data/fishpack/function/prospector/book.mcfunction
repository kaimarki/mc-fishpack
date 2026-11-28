# Runs AS a player (level 60+) who fished up a Prospector book
loot give @s loot fishpack:prospector/book
tellraw @s ["",{"text":"[FishPack] ","color":"aqua"},{"text":"Rare catch: ","color":"light_purple","bold":true},{"text":"a Prospector enchanted book!","color":"white"}]
playsound minecraft:entity.player.levelup player @s ~ ~ ~ 1 1.5
