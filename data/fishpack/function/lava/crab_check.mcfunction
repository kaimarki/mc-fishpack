# Runs AS a player: #crab = Crabber level on the rod in either hand (0 = none)
scoreboard players set #crab fishpack.tmp 0
execute if items entity @s weapon.* *[minecraft:enchantments~[{enchantments:"fishpack:crabber",levels:1}]] run scoreboard players set #crab fishpack.tmp 1
execute if items entity @s weapon.* *[minecraft:enchantments~[{enchantments:"fishpack:crabber",levels:2}]] run scoreboard players set #crab fishpack.tmp 2
execute if items entity @s weapon.* *[minecraft:enchantments~[{enchantments:"fishpack:crabber",levels:3}]] run scoreboard players set #crab fishpack.tmp 3
