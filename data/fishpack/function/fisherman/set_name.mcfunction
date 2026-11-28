# Runs AS the fisherman villager: name from his level, with a FULL warning while his container has no room
execute if entity @s[tag=!fishpack.full] if score @s fishpack.fm_level matches 1 run data modify entity @s CustomName set value {text:"Fisherman [Lv.1]",color:"gold",bold:1b}
execute if entity @s[tag=!fishpack.full] if score @s fishpack.fm_level matches 2 run data modify entity @s CustomName set value {text:"Fisherman [Lv.2]",color:"green",bold:1b}
execute if entity @s[tag=!fishpack.full] if score @s fishpack.fm_level matches 3 run data modify entity @s CustomName set value {text:"Fisherman [Lv.3]",color:"aqua",bold:1b}
execute if entity @s[tag=fishpack.full] if score @s fishpack.fm_level matches 1 run data modify entity @s CustomName set value [{text:"Fisherman [Lv.1]",color:"gold",bold:1b},{text:" - FULL",color:"red"}]
execute if entity @s[tag=fishpack.full] if score @s fishpack.fm_level matches 2 run data modify entity @s CustomName set value [{text:"Fisherman [Lv.2]",color:"green",bold:1b},{text:" - FULL",color:"red"}]
execute if entity @s[tag=fishpack.full] if score @s fishpack.fm_level matches 3 run data modify entity @s CustomName set value [{text:"Fisherman [Lv.3]",color:"aqua",bold:1b},{text:" - FULL",color:"red"}]
