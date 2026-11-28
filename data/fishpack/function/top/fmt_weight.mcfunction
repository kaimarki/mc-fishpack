# Runs AS a player: row.$(key) = "<kg>.<tenths> kg" from score $(obj) (grams)
$scoreboard players operation #kg fishpack.tmp = @s $(obj)
scoreboard players operation #kg fishpack.tmp /= #1000 fishpack.const
$scoreboard players operation #dec fishpack.tmp = @s $(obj)
scoreboard players operation #dec fishpack.tmp %= #1000 fishpack.const
scoreboard players operation #dec fishpack.tmp /= #100 fishpack.const
execute store result storage fishpack:tmp fmt.kg int 1 run scoreboard players get #kg fishpack.tmp
execute store result storage fishpack:tmp fmt.dec int 1 run scoreboard players get #dec fishpack.tmp
$data modify storage fishpack:tmp fmt.key set value "$(key)"
function fishpack:top/fmt_store with storage fishpack:tmp fmt
