# Runs AS + AT the player
$scoreboard players operation @s fishpack.rec_$(species) = #w fishpack.tmp
$scoreboard players operation #server fishpack.rec_$(species) = #w fishpack.tmp
$scoreboard players reset * fishpack.hold_$(species)
$scoreboard players set @s fishpack.hold_$(species) 1
$tellraw @a ["",{text:"[FishPack] ",color:"aqua",bold:true},{text:"NEW SERVER RECORD! ",color:"gold",bold:true},{selector:"@s",color:"yellow"},{text:" caught a $(kg).$(dec) kg Trophy $(name)!",color:"white"}]
execute as @a at @s run playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 0.8 1
function fishpack:trophy/firework_big
