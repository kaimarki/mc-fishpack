# Runs AS the fish item entity. Weight in grams: the lighter of two rolls, so heavy fish are rarer.
$execute store result score #w fishpack.tmp run random value $(min)..$(max)
$execute store result score #w2 fishpack.tmp run random value $(min)..$(max)
execute if score #w2 fishpack.tmp < #w fishpack.tmp run scoreboard players operation #w fishpack.tmp = #w2 fishpack.tmp

# kg with one decimal
scoreboard players operation #kg fishpack.tmp = #w fishpack.tmp
scoreboard players operation #kg fishpack.tmp /= #1000 fishpack.const
scoreboard players operation #dec fishpack.tmp = #w fishpack.tmp
scoreboard players operation #dec fishpack.tmp %= #1000 fishpack.const
scoreboard players operation #dec fishpack.tmp /= #100 fishpack.const
execute store result storage fishpack:tmp trophy.grams int 1 run scoreboard players get #w fishpack.tmp
execute store result storage fishpack:tmp trophy.kg int 1 run scoreboard players get #kg fishpack.tmp
execute store result storage fishpack:tmp trophy.dec int 1 run scoreboard players get #dec fishpack.tmp

function fishpack:trophy/apply with storage fishpack:tmp trophy
execute as @a[tag=fishpack.angler,limit=1] at @s run function fishpack:trophy/on_trophy with storage fishpack:tmp trophy
