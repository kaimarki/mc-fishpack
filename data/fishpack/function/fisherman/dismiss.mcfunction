# Runs AS the fisherman villager. Contract goes to the nearest player
# (not dropped, or it would land on the container and re-hire him).
loot give @p loot fishpack:item/contract
tellraw @a[distance=..16] ["",{"text":"[FishPack] ","color":"aqua"},{"text":"The Fisherman has departed and returned his contract.","color":"gray","italic":true}]
function fishpack:fisherman/depart
