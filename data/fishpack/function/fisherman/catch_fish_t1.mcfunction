# Level 1 fisherman: basic fish, no treasure
execute store result score #rand fishpack.rand run random value 1..4
execute if score #rand fishpack.rand matches 1..2 run summon minecraft:item ~ ~1 ~ {Item:{id:"minecraft:cod",count:1}}
execute if score #rand fishpack.rand matches 3 run summon minecraft:item ~ ~1 ~ {Item:{id:"minecraft:salmon",count:1}}
execute if score #rand fishpack.rand matches 4 run summon minecraft:item ~ ~1 ~ {Item:{id:"minecraft:tropical_fish",count:1}}
