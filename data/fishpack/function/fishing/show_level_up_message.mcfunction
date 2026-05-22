tellraw @s ["",{"text":"[FishPack] ","color":"aqua","bold":true},{"text":"LEVEL UP! ","color":"gold","bold":true},{"text":"Fishing Level: ","color":"white"},{"score":{"name":"@s","objective":"fishpack.level"},"color":"yellow","bold":true}]
execute if score @s fishpack.level matches 1..9 run tellraw @s {"text":"  Luck I active - small treasure boost while fishing.","color":"gray","italic":true}
execute if score @s fishpack.level matches 10 run tellraw @s {"text":"  Luck III unlocked - treasure odds increasing!","color":"green","italic":true}
execute if score @s fishpack.level matches 25 run tellraw @s {"text":"  Luck V unlocked - junk starts disappearing from your catch.","color":"green","italic":true}
execute if score @s fishpack.level matches 50 run tellraw @s {"text":"  Luck VIII unlocked - treasure is now common!","color":"gold","italic":true}
execute if score @s fishpack.level matches 75 run tellraw @s {"text":"  Luck XII unlocked - maximum treasure odds reached!","color":"aqua","italic":true}
execute if score @s fishpack.level matches 99 run tellraw @s {"text":"  MAX LEVEL reached! You are a true master angler.","color":"gold","bold":true,"italic":true}
playsound minecraft:entity.player.levelup player @s ~ ~ ~ 1 1
