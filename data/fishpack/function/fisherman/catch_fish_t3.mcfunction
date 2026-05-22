# Level 3 fisherman: generous fish drops and frequent treasure
execute store result score #rand fishpack.rand run random value 1..10
execute if score #rand fishpack.rand matches 1..2 run summon minecraft:item ~ ~1 ~ {Item:{id:"minecraft:cod",count:3}}
execute if score #rand fishpack.rand matches 3..4 run summon minecraft:item ~ ~1 ~ {Item:{id:"minecraft:salmon",count:2}}
execute if score #rand fishpack.rand matches 5..6 run loot spawn ~ ~1 ~ loot minecraft:gameplay/fishing/fish
execute if score #rand fishpack.rand matches 7..9 run loot spawn ~ ~1 ~ loot minecraft:gameplay/fishing/treasure
execute if score #rand fishpack.rand matches 10 run loot spawn ~ ~1 ~ loot minecraft:gameplay/fishing/fish
