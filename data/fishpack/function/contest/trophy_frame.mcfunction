# Runs AS an item frame holding a trophy. Facing: 0 = ceiling, 1 = floor, 2-5 = wall
# Show the engraving (contest number and winner) when someone looks at the frame
execute unless items entity @s contents *[minecraft:custom_name] run function fishpack:contest/trophy_name
# Repair the empty name an earlier version left behind
execute if data entity @s Item.components."minecraft:custom_name"{text:""} unless data entity @s Item.components."minecraft:custom_name".extra run function fishpack:contest/trophy_name
execute if entity @s[nbt={Facing:1b}] unless items entity @s contents *[minecraft:item_model="fishpack:fishing_trophy_floor"] run return run item modify entity @s contents {"type":"minecraft:set_components","components":{"minecraft:item_model":"fishpack:fishing_trophy_floor"}}
execute if entity @s[nbt={Facing:0b}] unless items entity @s contents *[minecraft:item_model="fishpack:fishing_trophy_ceiling"] run return run item modify entity @s contents {"type":"minecraft:set_components","components":{"minecraft:item_model":"fishpack:fishing_trophy_ceiling"}}
execute unless entity @s[nbt={Facing:0b}] unless entity @s[nbt={Facing:1b}] unless items entity @s contents *[minecraft:item_model="fishpack:fishing_trophy"] run item modify entity @s contents {"type":"minecraft:set_components","components":{"minecraft:item_model":"fishpack:fishing_trophy"}}
