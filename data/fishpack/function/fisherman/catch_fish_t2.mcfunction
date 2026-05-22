# Level 2 fisherman: better fish, small treasure chance
execute store result score #rand fishpack.rand run random value 1..10
execute if score #rand fishpack.rand matches 1..3 run summon minecraft:item ~ ~1 ~ {Item:{id:"minecraft:cod",count:2}}
execute if score #rand fishpack.rand matches 4..5 run summon minecraft:item ~ ~1 ~ {Item:{id:"minecraft:salmon",count:1}}
execute if score #rand fishpack.rand matches 6..7 run summon minecraft:item ~ ~1 ~ {Item:{id:"minecraft:cod",count:1}}
execute if score #rand fishpack.rand matches 8 run summon minecraft:item ~ ~1 ~ {Item:{id:"minecraft:pufferfish",count:1}}
execute if score #rand fishpack.rand matches 9 run summon minecraft:item ~ ~1 ~ {Item:{id:"minecraft:tropical_fish",count:1}}
execute if score #rand fishpack.rand matches 10 run loot spawn ~ ~1 ~ loot minecraft:gameplay/fishing/treasure
