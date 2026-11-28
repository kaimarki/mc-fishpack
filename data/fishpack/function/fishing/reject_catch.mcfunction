# Runs AS a player whose "catch" was an item that was already lying around: no XP, no points
scoreboard players set @s fishpack.catch_bonus 0
tellraw @s {"text":"[FishPack] That was not a fresh catch (an item that was already lying around), so it gives no XP.","color":"gray","italic":true}
