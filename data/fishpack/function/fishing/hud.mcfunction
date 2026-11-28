scoreboard players set #hud fishpack.tmp 0
scoreboard players enable @a fishpack.records
scoreboard players enable @a fishpack.top
execute as @a[tag=fishpack.init] if items entity @s weapon.mainhand minecraft:fishing_rod run function fishpack:fishing/show_progress
execute as @a[tag=fishpack.init] unless items entity @s weapon.mainhand minecraft:fishing_rod if items entity @s weapon.offhand minecraft:fishing_rod run function fishpack:fishing/show_progress
