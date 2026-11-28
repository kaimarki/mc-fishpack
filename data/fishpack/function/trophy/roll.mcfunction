# Runs AS the caught fish item entity: 4% chance to turn it into a trophy fish
execute store result score #roll fishpack.tmp run random value 1..100
execute unless score #roll fishpack.tmp matches 1..4 run return 0

execute if items entity @s contents minecraft:cod run data modify storage fishpack:tmp trophy set value {species:"cod",name:"Cod",min:1500,max:12000}
execute if items entity @s contents minecraft:salmon run data modify storage fishpack:tmp trophy set value {species:"salmon",name:"Salmon",min:2000,max:20000}
execute if items entity @s contents minecraft:tropical_fish run data modify storage fishpack:tmp trophy set value {species:"tropical",name:"Tropical Fish",min:150,max:1500}
execute if items entity @s contents minecraft:pufferfish run data modify storage fishpack:tmp trophy set value {species:"puffer",name:"Pufferfish",min:300,max:2500}
function fishpack:trophy/make with storage fishpack:tmp trophy
