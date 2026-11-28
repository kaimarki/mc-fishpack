# Runs AS a player: give ore from the deep sea floor
$loot give @s loot fishpack:prospector/ore_$(tier)
tellraw @s ["",{"text":"[FishPack] ","color":"aqua"},{"text":"Prospector: ","color":"gold"},{"text":"you dredged up ore from the sea floor!","color":"white"}]
playsound minecraft:block.amethyst_block.chime player @s ~ ~ ~ 1 0.8
