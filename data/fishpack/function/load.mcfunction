# FishPack — initialise scoreboards
scoreboard objectives add fishpack.level dummy
scoreboard objectives add fishpack.xp dummy
scoreboard objectives add fishpack.xp_needed dummy
scoreboard objectives add fishpack.catch_xp dummy
scoreboard objectives add fishpack.fm_tick dummy
scoreboard objectives add fishpack.fm_level dummy
scoreboard objectives add fishpack.const dummy
scoreboard objectives add fishpack.tmp dummy
scoreboard objectives add fishpack.rod_use minecraft.used:minecraft.fishing_rod

# Show the fishing level in the player list (Tab)
scoreboard objectives modify fishpack.level displayname {"text":"Fishing Lv","color":"aqua"}
scoreboard objectives setdisplay list fishpack.level

# Maths constant: XP needed = (level+1)*50
scoreboard players set #50 fishpack.const 50

# Migration from the marker-based chest link (no longer used)
scoreboard objectives remove fishpack.link_id
scoreboard objectives remove fishpack.next_id
scoreboard objectives remove fishpack.rand
kill @e[type=minecraft:marker,tag=fishpack.chest_anchor]

# Un-stick the fishing-catch advancement so XP works again after /reload
advancement revoke @a only fishpack:fishing/catch

tellraw @a ["",{"text":"[FishPack] ","color":"aqua","bold":true},{"text":"Fishing Level System active! Drop a Fisherman's Contract on a chest to hire a Fisherman.","color":"white"}]
