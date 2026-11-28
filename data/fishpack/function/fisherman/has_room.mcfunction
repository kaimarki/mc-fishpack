# Runs AT the container under the Fisherman. Returns 1 if this container or its other half has an empty slot.
execute if function fishpack:fisherman/has_free_slot run return 1
return run function fishpack:fisherman/partner_has_free_slot
