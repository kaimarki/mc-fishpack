# Runs AS + AT the player (tagged fishpack.angler) one tick after a catch.
# A real catch spawns a brand-new item entity at the bobber that has not ticked yet (Age 0; Age 1 as a fallback).
# Pulling in an item that was already lying around (e.g. a dropped fish) also counts as a catch for the game,
# but that item is old, so no fresh item is found and the catch is rejected.
scoreboard players set #genuine fishpack.tmp 0
scoreboard players set #pts fishpack.tmp 0
tag @e[type=minecraft:item,distance=..64,nbt={Age:0s}] add fishpack.fresh
tag @e[type=minecraft:item,distance=..64,nbt={Age:1s}] add fishpack.fresh
execute if entity @e[type=minecraft:item,tag=fishpack.fresh] run scoreboard players set #genuine fishpack.tmp 1
execute if score #genuine fishpack.tmp matches 1 as @e[type=minecraft:item,tag=fishpack.fresh,sort=nearest,limit=1] run function fishpack:fishing/inspect_catch
tag @e[type=minecraft:item,tag=fishpack.fresh] remove fishpack.fresh
