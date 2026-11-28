# Runs AS the fisherman villager whose container no longer exists
loot spawn ~ ~ ~ loot fishpack:item/contract
tellraw @a[distance=..16] ["",{"text":"[FishPack] ","color":"aqua"},{"text":"The Fisherman's container is gone, so he left. His contract was dropped.","color":"gray","italic":true}]
function fishpack:fisherman/depart
