tellraw @s ["",{"text":"[FishPack] ","color":"aqua","bold":true},{"text":"LEVEL UP! ","color":"gold","bold":true},{"text":"Fishing Level: ","color":"white"},{"score":{"name":"@s","objective":"fishpack.level"},"color":"yellow","bold":true}]
execute if score @s fishpack.level matches 1 run tellraw @s {"text":"  Luck I active - small treasure boost while fishing.","color":"gray","italic":true}
execute if score @s fishpack.level matches 25 run tellraw @s {"text":"  Luck II unlocked - a little more treasure, a little less junk.","color":"green","italic":true}
execute if score @s fishpack.level matches 50 run tellraw @s {"text":"  Luck III unlocked - treasure odds increasing!","color":"gold","italic":true}
execute if score @s fishpack.level matches 75 run tellraw @s {"text":"  Luck IV unlocked - maximum treasure odds reached!","color":"aqua","italic":true}
execute if score @s fishpack.level matches 99 run tellraw @s {"text":"  MAX LEVEL reached! You are a true master angler.","color":"gold","bold":true,"italic":true}
execute if score @s fishpack.level matches 1 run tellraw @s ["",{"text":"  Name colour: ","color":"white"},{"selector":"@s","color":"gray"},{"text":" (1)","color":"gray"}]
execute if score @s fishpack.level matches 10 run tellraw @s ["",{"text":"  Name colour: ","color":"white"},{"selector":"@s","color":"white"},{"text":" (10)","color":"white"}]
execute if score @s fishpack.level matches 20 run tellraw @s ["",{"text":"  New catch unlocked: ","color":"yellow"},{"text":"Oak logs, Raw copper","color":"white","italic":true}]
execute if score @s fishpack.level matches 25 run tellraw @s ["",{"text":"  Name colour: ","color":"white"},{"selector":"@s","color":"yellow"},{"text":" (25)","color":"yellow"}]
execute if score @s fishpack.level matches 30 run tellraw @s ["",{"text":"  New catch unlocked: ","color":"yellow"},{"text":"Coal, Charcoal, Clay","color":"white","italic":true}]
execute if score @s fishpack.level matches 40 run tellraw @s ["",{"text":"  New catch unlocked: ","color":"yellow"},{"text":"Lapis, Redstone, Glowstone, Nether Quartz","color":"white","italic":true}]
execute if score @s fishpack.level matches 45 run tellraw @s ["",{"text":"  New skill: ","color":"aqua"},{"text":"Sometimes catch 2 fish at once","color":"white","italic":true}]
execute if score @s fishpack.level matches 50 run tellraw @s ["",{"text":"  Name colour: ","color":"white"},{"selector":"@s","color":"gold"},{"text":" (50)","color":"gold"}]
execute if score @s fishpack.level matches 50 run tellraw @s ["",{"text":"  Lava fishing unlocked: ","color":"red"},{"text":"craft a Dragon Rod and fish in Nether lava","color":"white","italic":true}]
execute if score @s fishpack.level matches 50 run tellraw @s ["",{"text":"  New catch unlocked: ","color":"yellow"},{"text":"Raw Iron, Raw Gold","color":"white","italic":true}]
execute if score @s fishpack.level matches 55 run tellraw @s ["",{"text":"  New skill: ","color":"aqua"},{"text":"Sometimes catch 3 fish at once","color":"white","italic":true}]
execute if score @s fishpack.level matches 60 run tellraw @s ["",{"text":"  Rare catch unlocked: ","color":"light_purple"},{"text":"Prospector enchanted book","color":"white","italic":true}]
execute if score @s fishpack.level matches 60 run tellraw @s ["",{"text":"  New catch unlocked: ","color":"yellow"},{"text":"Emeralds, Amethyst","color":"white","italic":true}]
execute if score @s fishpack.level matches 70 run tellraw @s ["",{"text":"  New catch unlocked: ","color":"yellow"},{"text":"Golden Apples, Tridents","color":"white","italic":true}]
execute if score @s fishpack.level matches 75 run tellraw @s ["",{"text":"  Name colour: ","color":"white"},{"selector":"@s","color":"aqua"},{"text":" (75)","color":"aqua"}]
execute if score @s fishpack.level matches 75 run tellraw @s ["",{"text":"  New skill: ","color":"aqua"},{"text":"Sometimes catch 4 fish at once","color":"white","italic":true}]
execute if score @s fishpack.level matches 80 run tellraw @s ["",{"text":"  New catch unlocked: ","color":"yellow"},{"text":"Diamonds, Shulker Shells, Heart of the Sea","color":"white","italic":true}]
execute if score @s fishpack.level matches 90 run tellraw @s ["",{"text":"  Reward: ","color":"light_purple"},{"text":"Elder Rod","color":"light_purple","bold":true,"italic":true}]
execute if score @s fishpack.level matches 90 run tellraw @s ["",{"text":"  New catch unlocked: ","color":"yellow"},{"text":"Ancient Debris, Netherite Scrap, Wither Skeleton Skulls","color":"white","italic":true}]
execute if score @s fishpack.level matches 99 run tellraw @s ["",{"text":"  Bonus: ","color":"aqua"},{"text":"always catch 3 fish, and a 1 in 200 chance of an ","color":"white"},{"text":"Elytra","color":"aqua","bold":true}]
execute if score @s fishpack.level matches 99 run tellraw @s ["",{"text":"  Name colour: ","color":"white"},{"selector":"@s","color":"light_purple"},{"text":" (99)","color":"light_purple","bold":true}]
playsound minecraft:entity.player.levelup player @s ~ ~ ~ 1 1
