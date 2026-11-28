# Runs AT the container under the Fisherman. Returns 1 if the catch was stored, 0 if there was no room.
# #fm_level fishpack.tmp must be set by the caller.

# 1) A free slot here, then in the other half of a double chest. One catch is a single stack, so it always fits.
execute if function fishpack:fisherman/has_free_slot run return run function fishpack:fisherman/insert_catch
execute if function fishpack:fisherman/partner_has_free_slot run return run function fishpack:fisherman/at_partner {fn:"fishpack:fisherman/insert_catch"}

# 2) Every slot is taken: top up stacks that are not full yet. Whatever does not fit is thrown back.
execute if function fishpack:fisherman/top_up run return 1
execute if function fishpack:fisherman/partner_top_up run return 1
return 0
