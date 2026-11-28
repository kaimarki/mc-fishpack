# Reward of fishpack:fishing/catch. Revoke so it can fire again next catch.
advancement revoke @s only fishpack:fishing/catch

# Safety: initialise if missing (e.g. player joined after load)
execute unless entity @s[tag=fishpack.init] run function fishpack:fishing/init_player

# The rarity advancements (catch_pufferfish/tropical/rare) fire for the same catch, in no fixed order.
# Flag the catch and let process_catch add up XP on the next tick, once every bonus is in.
tag @s add fishpack.caught
