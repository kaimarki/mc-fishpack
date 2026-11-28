# Runs AS + AT the player
$scoreboard players operation @s fishpack.rec_$(species) = #w fishpack.tmp
$tellraw @s ["",{text:"[FishPack] ",color:"aqua"},{text:"New personal record! ",color:"green",bold:true},{text:"$(name): $(kg).$(dec) kg",color:"white"}]
playsound minecraft:entity.player.levelup player @s ~ ~ ~ 1 1.2
function fishpack:trophy/firework_small
