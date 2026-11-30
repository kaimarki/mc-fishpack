# Runs AS an item frame holding a trophy without a custom name: name it "Fishing Contest #N · Champion: <name>"
# from its engraving (lore lines 0 and 1). Item frames show the item's custom name when you look at them.
# Built in storage first: the item re-reads its components after every data modify, which would collapse a half-built name.
data modify storage fishpack:tmp tname set value {text:"",italic:false,extra:[]}
data modify storage fishpack:tmp tname.extra append from entity @s Item.components."minecraft:lore"[0]
data modify storage fishpack:tmp tname.extra append value {text:"  ·  ",color:"dark_gray"}
data modify storage fishpack:tmp tname.extra append from entity @s Item.components."minecraft:lore"[1]
data modify entity @s Item.components."minecraft:custom_name" set from storage fishpack:tmp tname
