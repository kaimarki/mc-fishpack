# Counts water (incl. kelp and seagrass) straight down, one block per call, up to 30
execute unless block ~ ~ ~ #fishpack:deep_water run return 0
scoreboard players add #pdepth fishpack.tmp 1
execute if score #pdepth fishpack.tmp matches 30.. run return 1
execute positioned ~ ~-1 ~ run function fishpack:prospector/depth_step
