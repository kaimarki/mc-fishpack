# Runs when the timer reaches 0
scoreboard players set #active fishpack.cstate 0
bossbar remove fishpack:contest
tag @a remove fishpack.place1
tag @a remove fishpack.place2
tag @a remove fishpack.place3

# Place 1: best score among players not placed yet
scoreboard players set #p1 fishpack.cstate 0
execute as @a[scores={fishpack.contest=1..}] run scoreboard players operation #p1 fishpack.cstate > @s fishpack.contest
execute if score #p1 fishpack.cstate matches 1.. as @a[scores={fishpack.contest=1..}] if score @s fishpack.contest = #p1 fishpack.cstate run tag @s add fishpack.place1

# Place 2: best score among players not placed yet
scoreboard players set #p2 fishpack.cstate 0
execute as @a[scores={fishpack.contest=1..},tag=!fishpack.place1] run scoreboard players operation #p2 fishpack.cstate > @s fishpack.contest
execute if score #p2 fishpack.cstate matches 1.. as @a[scores={fishpack.contest=1..},tag=!fishpack.place1] if score @s fishpack.contest = #p2 fishpack.cstate run tag @s add fishpack.place2

# Place 3: best score among players not placed yet
scoreboard players set #p3 fishpack.cstate 0
execute as @a[scores={fishpack.contest=1..},tag=!fishpack.place1,tag=!fishpack.place2] run scoreboard players operation #p3 fishpack.cstate > @s fishpack.contest
execute if score #p3 fishpack.cstate matches 1.. as @a[scores={fishpack.contest=1..},tag=!fishpack.place1,tag=!fishpack.place2] if score @s fishpack.contest = #p3 fishpack.cstate run tag @s add fishpack.place3

# Results (players who tie share the place)
tellraw @a ["",{"text":"[FishPack] ","color":"aqua","bold":true},{"text":"The fishing contest is over!","color":"gold","bold":true}]
execute if score #p1 fishpack.cstate matches 0 run tellraw @a {"text":"  Nobody caught anything. Better luck next time!","color":"gray","italic":true}
execute if score #p1 fishpack.cstate matches 1.. run tellraw @a ["",{"text":"  1st  ","color":"gold","bold":true},{"selector":"@a[tag=fishpack.place1]"},{"text":"  - ","color":"gray"},{"score":{"name":"#p1","objective":"fishpack.cstate"},"color":"gold"},{"text":" points","color":"gray"}]
execute if score #p2 fishpack.cstate matches 1.. run tellraw @a ["",{"text":"  2nd  ","color":"white","bold":true},{"selector":"@a[tag=fishpack.place2]"},{"text":"  - ","color":"gray"},{"score":{"name":"#p2","objective":"fishpack.cstate"},"color":"white"},{"text":" points","color":"gray"}]
execute if score #p3 fishpack.cstate matches 1.. run tellraw @a ["",{"text":"  3rd  ","color":"#cd7f32","bold":true},{"selector":"@a[tag=fishpack.place3]"},{"text":"  - ","color":"gray"},{"score":{"name":"#p3","objective":"fishpack.cstate"},"color":"#cd7f32"},{"text":" points","color":"gray"}]

title @a times 10 80 20
execute if score #p1 fishpack.cstate matches 1.. run title @a title ["",{"text":"Winner: ","color":"gold","bold":true},{"selector":"@a[tag=fishpack.place1]"}]
execute if score #p1 fishpack.cstate matches 1.. run title @a subtitle ["",{"score":{"name":"#p1","objective":"fishpack.cstate"},"color":"yellow"},{"text":" points","color":"yellow"}]
execute if score #p1 fishpack.cstate matches 0 run title @a title {"text":"Contest over","color":"gray"}
execute as @a at @s run playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 0.8 1

# Contest number, engraved on the trophy
execute if score #p1 fishpack.cstate matches 1.. run scoreboard players add #contests fishpack.cstate 1

# Prizes and fireworks
execute as @a[tag=fishpack.place1] at @s run function fishpack:trophy/firework_big
execute as @a[tag=fishpack.place1] run loot give @s loot fishpack:contest/first
execute as @a[tag=fishpack.place1] run loot give @s loot fishpack:contest/trophy
execute as @a[tag=fishpack.place2] run loot give @s loot fishpack:contest/second
execute as @a[tag=fishpack.place3] run loot give @s loot fishpack:contest/third

# Lifetime placings (kept forever, shown in /trigger fishpack.records)
scoreboard players add @a[tag=fishpack.place1] fishpack.wins_1 1
scoreboard players add @a[tag=fishpack.place2] fishpack.wins_2 1
scoreboard players add @a[tag=fishpack.place3] fishpack.wins_3 1
execute as @a[tag=fishpack.place1] run tellraw @s ["",{"text":"  You won! Your prize and trophy are in your inventory. Contest wins: ","color":"gold"},{"score":{"name":"@s","objective":"fishpack.wins_1"},"color":"yellow","bold":true}]
execute as @a[tag=fishpack.place2] run tellraw @s ["",{"text":"  2nd place! Your prize is in your inventory. Times 2nd: ","color":"white"},{"score":{"name":"@s","objective":"fishpack.wins_2"},"color":"white","bold":true}]
execute as @a[tag=fishpack.place3] run tellraw @s ["",{"text":"  3rd place! Your prize is in your inventory. Times 3rd: ","color":"#cd7f32"},{"score":{"name":"@s","objective":"fishpack.wins_3"},"color":"#cd7f32","bold":true}]
# Fishing XP: 500 / 300 / 200 for the top 3, 100 for everyone else who scored
execute as @a[tag=fishpack.place1] run function fishpack:contest/give_xp {xp:500}
execute as @a[tag=fishpack.place2] run function fishpack:contest/give_xp {xp:300}
execute as @a[tag=fishpack.place3] run function fishpack:contest/give_xp {xp:200}
execute as @a[scores={fishpack.contest=1..},tag=!fishpack.place1,tag=!fishpack.place2,tag=!fishpack.place3] run function fishpack:contest/give_xp {xp:100}

tag @a remove fishpack.place1
tag @a remove fishpack.place2
tag @a remove fishpack.place3

# Sidebar: this round's points for 15 s, then the all-time Hall of Fame (contest wins) for 15 s
scoreboard players set #cleanup fishpack.cstate 600
