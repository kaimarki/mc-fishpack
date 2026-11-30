# Runs AS the bobber's owner, in the bobber's dimension. #lok 1 = may lava fish; #lure = Lure level
scoreboard players set #lrod fishpack.tmp 0
execute if items entity @s weapon.* *[minecraft:custom_data~{fishpack_dragon:1b}] run scoreboard players set #lrod fishpack.tmp 1
execute if items entity @s weapon.* *[minecraft:custom_data~{fishpack_elder:1b}] run scoreboard players set #lrod fishpack.tmp 1
execute unless dimension minecraft:the_nether if score #lrod fishpack.tmp matches 1 run return run tellraw @s ["",{"text":"[FishPack] ","color":"aqua"},{"text":"Lava fishing only works in the ","color":"gray"},{"text":"Nether","color":"red"},{"text":".","color":"gray"}]
execute unless dimension minecraft:the_nether run return 0
execute if score #lrod fishpack.tmp matches 0 run return run tellraw @s ["",{"text":"[FishPack] ","color":"aqua"},{"text":"A normal rod can't fish in lava. Craft a ","color":"gray"},{"text":"Dragon Rod","color":"red"},{"text":" (or use the Elder Rod).","color":"gray"}]
execute unless score @s fishpack.level matches 50.. run return run tellraw @s ["",{"text":"[FishPack] ","color":"aqua"},{"text":"Lava fishing unlocks at Fishing Level 50 ","color":"gray"},{"text":"(you are ","color":"dark_gray"},{"score":{"name":"@s","objective":"fishpack.level"},"color":"yellow"},{"text":")","color":"dark_gray"}]
scoreboard players set #lok fishpack.tmp 1
execute if items entity @s weapon.* *[minecraft:enchantments~[{enchantments:"minecraft:lure",levels:1}]] run scoreboard players set #lure fishpack.tmp 1
execute if items entity @s weapon.* *[minecraft:enchantments~[{enchantments:"minecraft:lure",levels:2}]] run scoreboard players set #lure fishpack.tmp 2
execute if items entity @s weapon.* *[minecraft:enchantments~[{enchantments:"minecraft:lure",levels:3}]] run scoreboard players set #lure fishpack.tmp 3
