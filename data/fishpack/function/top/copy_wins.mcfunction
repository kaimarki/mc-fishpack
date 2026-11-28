# Runs AS a player: show1/2/3 = wins_1/2/3 (0 when unset; an unset source leaves the 0)
scoreboard players set @s fishpack.show1 0
scoreboard players set @s fishpack.show2 0
scoreboard players set @s fishpack.show3 0
scoreboard players operation @s fishpack.show1 = @s fishpack.wins_1
scoreboard players operation @s fishpack.show2 = @s fishpack.wins_2
scoreboard players operation @s fishpack.show3 = @s fishpack.wins_3
