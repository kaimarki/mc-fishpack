# Runs AS a player (level 60+) who fished up a Prospector book. Level III only comes with the Elder Rod (#elder).
execute if score #elder fishpack.tmp matches 1 run loot give @s loot fishpack:prospector/book_elder
execute unless score #elder fishpack.tmp matches 1 run loot give @s loot fishpack:prospector/book
tellraw @s ["",{"text":"[FishPack] ","color":"aqua"},{"text":"Rare catch: ","color":"light_purple","bold":true},{"text":"a Prospector enchanted book!","color":"white"}]
playsound minecraft:entity.player.levelup player @s ~ ~ ~ 1 1.5
