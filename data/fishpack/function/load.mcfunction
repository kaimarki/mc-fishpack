# FishPack — initialise scoreboards
scoreboard objectives add fishpack.level dummy
scoreboard objectives add fishpack.xp dummy
scoreboard objectives add fishpack.xp_needed dummy
scoreboard objectives add fishpack.catch_xp dummy
scoreboard objectives add fishpack.fm_tick dummy
scoreboard objectives add fishpack.fm_level dummy
scoreboard objectives add fishpack.const dummy
scoreboard objectives add fishpack.tmp dummy
scoreboard objectives add fishpack.catch_bonus dummy
scoreboard objectives add fishpack.rec_cod dummy
scoreboard objectives add fishpack.hold_cod dummy
scoreboard objectives add fishpack.rec_salmon dummy
scoreboard objectives add fishpack.hold_salmon dummy
scoreboard objectives add fishpack.rec_tropical dummy
scoreboard objectives add fishpack.hold_tropical dummy
scoreboard objectives add fishpack.rec_puffer dummy
scoreboard objectives add fishpack.hold_puffer dummy
scoreboard objectives add fishpack.records trigger
scoreboard objectives add fishpack.cstate dummy
scoreboard objectives add fishpack.wins_1 dummy
scoreboard objectives add fishpack.wins_2 dummy
scoreboard objectives add fishpack.wins_3 dummy
scoreboard objectives modify fishpack.wins_1 displayname {"text":"Contest wins (all time)","color":"gold","bold":true}
# Display copies (0 when unset) so wins_1 only ever holds real winners, for the Hall of Fame sidebar
scoreboard objectives add fishpack.show1 dummy
scoreboard objectives add fishpack.show2 dummy
scoreboard objectives add fishpack.show3 dummy
scoreboard objectives add fishpack.rank dummy
scoreboard objectives add fishpack.top trigger
# 1 = this player has received their Elder Rod (level 90 reward, given once)
scoreboard objectives add fishpack.elder_rod dummy
# Remove 0 entries an earlier version created, so the Hall of Fame only lists real winners
scoreboard players reset @a[scores={fishpack.wins_1=0}] fishpack.wins_1
scoreboard players reset @a[scores={fishpack.wins_2=0}] fishpack.wins_2
scoreboard players reset @a[scores={fishpack.wins_3=0}] fishpack.wins_3
scoreboard objectives add fishpack.contest dummy {"text":"Fishing Contest","color":"gold","bold":true}
scoreboard objectives add fishpack.rod_use minecraft.used:minecraft.fishing_rod
# Lava fishing: bobber wait timer and Lure level, player's reel-in window after a bite
scoreboard objectives add fishpack.lava_t dummy
scoreboard objectives add fishpack.lava_l dummy
scoreboard objectives add fishpack.lava_w dummy

scoreboard objectives modify fishpack.level displayname {"text":"Fishing Lv","color":"aqua"}

# Level teams: the level shows after the name on the nametag and in Tab
function fishpack:setup/create_teams
execute as @a[tag=fishpack.init] run function fishpack:fishing/update_team

# Tab: the team suffix already shows the level, but in singleplayer the game only opens the Tab list when a
# list objective is displayed. Use a separate empty objective with a blank number format for that slot.
# (A number format applies everywhere a score is shown, so it must not go on fishpack.level itself.)
scoreboard objectives modify fishpack.level numberformat
scoreboard objectives add fishpack.tab dummy
scoreboard objectives modify fishpack.tab numberformat blank
scoreboard objectives setdisplay list fishpack.tab

# Maths constant: XP needed = (level+1)*50
scoreboard players set #50 fishpack.const 50
scoreboard players set #100 fishpack.const 100
scoreboard players set #1000 fishpack.const 1000
scoreboard players set #20 fishpack.const 20
scoreboard players set #60 fishpack.const 60
scoreboard players set #1200 fishpack.const 1200

# Trophy fish chance in % (admin setting, kept across reloads). Default 4.
execute unless score #trophy_chance fishpack.const matches 0.. run scoreboard players set #trophy_chance fishpack.const 4

# Migration from the marker-based chest link (no longer used)
scoreboard objectives remove fishpack.link_id
scoreboard objectives remove fishpack.next_id
scoreboard objectives remove fishpack.rand
kill @e[type=minecraft:marker,tag=fishpack.chest_anchor]

# Un-stick the fishing-catch advancement so XP works again after /reload
advancement revoke @a only fishpack:fishing/catch
advancement revoke @a only fishpack:fishing/catch_pufferfish
advancement revoke @a only fishpack:fishing/catch_tropical
advancement revoke @a only fishpack:fishing/catch_rare
tag @a remove fishpack.caught

tellraw @a ["",{"text":"[FishPack] ","color":"aqua","bold":true},{"text":"Fishing Level System active! Drop a Fisherman's Contract on a chest to hire a Fisherman.","color":"white"}]

# Trophies already in loaded item frames: match the frame's direction once
kill @e[type=minecraft:text_display,tag=fishpack.trophy_label]
execute as @e[type=#fishpack:item_frames] if items entity @s contents *[minecraft:custom_data~{fishpack_trophy:1b}] run function fishpack:contest/trophy_frame
