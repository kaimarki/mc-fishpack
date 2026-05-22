# FishPack — initialise scoreboards
scoreboard objectives add fishpack.level dummy
scoreboard objectives add fishpack.xp dummy
scoreboard objectives add fishpack.xp_needed dummy
scoreboard objectives add fishpack.catch_xp dummy
scoreboard objectives add fishpack.fm_tick dummy
scoreboard objectives add fishpack.fm_level dummy
scoreboard objectives add fishpack.rand dummy
scoreboard objectives add fishpack.const dummy
scoreboard objectives add fishpack.tmp dummy
scoreboard objectives add fishpack.link_id dummy
scoreboard objectives add fishpack.next_id dummy

# Maths constant: XP needed = (level+1)*50, so we store 50 here
scoreboard players set #50 fishpack.const 50

# Un-stick the fishing-catch advancement so XP works again after /reload
advancement revoke @a only fishpack:fishing/catch

tellraw @a ["",{"text":"[FishPack] ","color":"aqua","bold":true},{"text":"Fishing Level System active! Right-click a chest with the Fisherman's Contract to link a Fisherman.","color":"white"}]
