# Runs AT the caught item (where the hook was): ocean biome? (#pocean) and how deep the water below is (#pdepth, max 30)
scoreboard players set #pocean fishpack.tmp 0
execute if biome ~ ~ ~ #minecraft:is_ocean run scoreboard players set #pocean fishpack.tmp 1
scoreboard players set #pdepth fishpack.tmp 0
execute positioned ~ ~-1 ~ run function fishpack:prospector/depth_step
