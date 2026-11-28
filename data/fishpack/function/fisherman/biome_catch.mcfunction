# Runs AT the container. Inserts the local specialty catch; returns 0 where the biome has none.
execute if biome ~ ~ ~ #fishpack:warm_fish run return run loot insert ~ ~ ~ loot fishpack:fisherman/biome/warm
execute if biome ~ ~ ~ #fishpack:cold_fish run return run loot insert ~ ~ ~ loot fishpack:fisherman/biome/cold
execute if biome ~ ~ ~ #fishpack:ocean_fish run return run loot insert ~ ~ ~ loot fishpack:fisherman/biome/ocean
execute if biome ~ ~ ~ #fishpack:river_fish run return run loot insert ~ ~ ~ loot fishpack:fisherman/biome/river
return 0
