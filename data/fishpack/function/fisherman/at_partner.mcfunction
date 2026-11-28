# Runs AT one half of a double chest: runs $(fn) at the other half and returns its result.
# Returns 0 for a single chest or a barrel. The other half sits clockwise of the facing for type=left, counter-clockwise for type=right.
$execute if block ~ ~ ~ #fishpack:chests[facing=north,type=left] positioned ~1 ~ ~ run return run function $(fn)
$execute if block ~ ~ ~ #fishpack:chests[facing=north,type=right] positioned ~-1 ~ ~ run return run function $(fn)
$execute if block ~ ~ ~ #fishpack:chests[facing=south,type=left] positioned ~-1 ~ ~ run return run function $(fn)
$execute if block ~ ~ ~ #fishpack:chests[facing=south,type=right] positioned ~1 ~ ~ run return run function $(fn)
$execute if block ~ ~ ~ #fishpack:chests[facing=east,type=left] positioned ~ ~ ~1 run return run function $(fn)
$execute if block ~ ~ ~ #fishpack:chests[facing=east,type=right] positioned ~ ~ ~-1 run return run function $(fn)
$execute if block ~ ~ ~ #fishpack:chests[facing=west,type=left] positioned ~ ~ ~-1 run return run function $(fn)
$execute if block ~ ~ ~ #fishpack:chests[facing=west,type=right] positioned ~ ~ ~1 run return run function $(fn)
return 0
