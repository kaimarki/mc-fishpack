# Runs AS a player: #prosp fishpack.tmp = Prospector level on the rod in either hand (0 = none)
scoreboard players set #prosp fishpack.tmp 0
execute if items entity @s weapon.mainhand *[minecraft:enchantments~[{enchantments:"fishpack:prospector",levels:1}]] run scoreboard players set #prosp fishpack.tmp 1
execute if items entity @s weapon.offhand *[minecraft:enchantments~[{enchantments:"fishpack:prospector",levels:1}]] run scoreboard players set #prosp fishpack.tmp 1
execute if items entity @s weapon.mainhand *[minecraft:enchantments~[{enchantments:"fishpack:prospector",levels:2}]] run scoreboard players set #prosp fishpack.tmp 2
execute if items entity @s weapon.offhand *[minecraft:enchantments~[{enchantments:"fishpack:prospector",levels:2}]] run scoreboard players set #prosp fishpack.tmp 2
execute if items entity @s weapon.mainhand *[minecraft:enchantments~[{enchantments:"fishpack:prospector",levels:3}]] run scoreboard players set #prosp fishpack.tmp 3
execute if items entity @s weapon.offhand *[minecraft:enchantments~[{enchantments:"fishpack:prospector",levels:3}]] run scoreboard players set #prosp fishpack.tmp 3
