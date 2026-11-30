# Runs AS an item frame holding a trophy, AT the label spot (rotated like the frame): "Fishing Contest #N" / "Champion: <name>"
data modify storage fishpack:tmp tlabel set value {text:"",extra:[]}
data modify storage fishpack:tmp tlabel.extra append from entity @s Item.components."minecraft:lore"[0]
data modify storage fishpack:tmp tlabel.extra append value "\n"
data modify storage fishpack:tmp tlabel.extra append from entity @s Item.components."minecraft:lore"[1]
$summon minecraft:text_display ~ ~ ~ {Tags:["fishpack.trophy_label","fishpack.lbl_$(kind)","fishpack.new_label"],billboard:"center",view_range:0.3f,background:1073741824}
data modify entity @n[type=minecraft:text_display,tag=fishpack.new_label] text set from storage fishpack:tmp tlabel
# Keep the frame's facing on the label so the cleanup can find its frame again
tp @n[type=minecraft:text_display,tag=fishpack.new_label] ~ ~ ~ ~ ~
tag @e[type=minecraft:text_display,tag=fishpack.new_label] remove fishpack.new_label
