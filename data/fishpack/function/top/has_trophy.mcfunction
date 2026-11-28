# Runs AS a player: 1 if they hold any trophy fish record
execute if score @s fishpack.rec_cod matches 1.. run return 1
execute if score @s fishpack.rec_salmon matches 1.. run return 1
execute if score @s fishpack.rec_tropical matches 1.. run return 1
execute if score @s fishpack.rec_puffer matches 1.. run return 1
return 0
