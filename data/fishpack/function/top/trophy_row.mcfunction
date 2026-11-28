# Runs AS a player with at least one trophy record: one line with their best fish per type
scoreboard players add #rows fishpack.tmp 1
data modify storage fishpack:tmp row.cod set value "-"
execute if score @s fishpack.rec_cod matches 1.. run function fishpack:top/fmt_weight {key:"cod",obj:"fishpack.rec_cod"}
data modify storage fishpack:tmp row.salmon set value "-"
execute if score @s fishpack.rec_salmon matches 1.. run function fishpack:top/fmt_weight {key:"salmon",obj:"fishpack.rec_salmon"}
data modify storage fishpack:tmp row.tropical set value "-"
execute if score @s fishpack.rec_tropical matches 1.. run function fishpack:top/fmt_weight {key:"tropical",obj:"fishpack.rec_tropical"}
data modify storage fishpack:tmp row.puffer set value "-"
execute if score @s fishpack.rec_puffer matches 1.. run function fishpack:top/fmt_weight {key:"puffer",obj:"fishpack.rec_puffer"}
function fishpack:top/print_row with storage fishpack:tmp row
