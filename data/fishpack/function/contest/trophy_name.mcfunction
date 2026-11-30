# Runs AS an item frame holding a trophy without a custom name: name it "Fishing Contest #N · Champion: <name>"
# from its engraving (lore lines 0 and 1). Item frames show the item's custom name when you look at them.
data modify entity @s Item.components."minecraft:custom_name" set value [{"text":"","italic":false}]
data modify entity @s Item.components."minecraft:custom_name" append from entity @s Item.components."minecraft:lore"[0]
data modify entity @s Item.components."minecraft:custom_name" append value {"text":"  ·  ","color":"dark_gray"}
data modify entity @s Item.components."minecraft:custom_name" append from entity @s Item.components."minecraft:lore"[1]
