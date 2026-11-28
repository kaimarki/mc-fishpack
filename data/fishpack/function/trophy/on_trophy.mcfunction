# Runs AS + AT the player who caught the trophy. #w fishpack.tmp holds the weight in grams.
scoreboard players add @s fishpack.catch_bonus 20
scoreboard players add #pts fishpack.tmp 5
$tellraw @s ["",{text:"[FishPack] ",color:"aqua"},{text:"Trophy catch! ",color:"gold",bold:true},{text:"$(name), $(kg).$(dec) kg",color:"yellow"},{text:"  (+20 XP)",color:"gold"}]
playsound minecraft:block.note_block.bell player @s ~ ~ ~ 1 1.5

# Server record first (it is also a personal record), otherwise a personal record
$execute unless score #server fishpack.rec_$(species) >= #w fishpack.tmp run return run function fishpack:trophy/server_record with storage fishpack:tmp trophy
$execute unless score @s fishpack.rec_$(species) >= #w fishpack.tmp run function fishpack:trophy/personal_record with storage fishpack:tmp trophy
