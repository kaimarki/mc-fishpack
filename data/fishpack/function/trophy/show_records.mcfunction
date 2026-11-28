# Runs AS a player who used /trigger fishpack.records
scoreboard players set @s fishpack.records 0
tellraw @s ["",{text:"[FishPack] ",color:"aqua"},{text:"Your records",color:"gold",bold:true}]

# Cod
scoreboard players operation #pk fishpack.tmp = @s fishpack.rec_cod
scoreboard players operation #pk fishpack.tmp /= #1000 fishpack.const
scoreboard players operation #pd fishpack.tmp = @s fishpack.rec_cod
scoreboard players operation #pd fishpack.tmp %= #1000 fishpack.const
scoreboard players operation #pd fishpack.tmp /= #100 fishpack.const
scoreboard players operation #sk fishpack.tmp = #server fishpack.rec_cod
scoreboard players operation #sk fishpack.tmp /= #1000 fishpack.const
scoreboard players operation #sd fishpack.tmp = #server fishpack.rec_cod
scoreboard players operation #sd fishpack.tmp %= #1000 fishpack.const
scoreboard players operation #sd fishpack.tmp /= #100 fishpack.const
execute unless score #server fishpack.rec_cod matches 1.. run tellraw @s ["",{text:"  Cod: ",color:"white"},{text:"no trophy caught yet",color:"dark_gray",italic:true}]
execute if score #server fishpack.rec_cod matches 1.. unless score @s fishpack.rec_cod matches 1.. run tellraw @s ["",{text:"  Cod: ",color:"white"},{text:"you -",color:"gray"},{text:"  |  server ",color:"dark_gray"},{score:{name:"#sk",objective:"fishpack.tmp"},color:"gold"},{text:".",color:"gold"},{score:{name:"#sd",objective:"fishpack.tmp"},color:"gold"},{text:" kg ",color:"gold"},{selector:"@a[scores={fishpack.hold_cod=1}]",color:"yellow"}]
execute if score #server fishpack.rec_cod matches 1.. if score @s fishpack.rec_cod matches 1.. run tellraw @s ["",{text:"  Cod: ",color:"white"},{text:"you ",color:"gray"},{score:{name:"#pk",objective:"fishpack.tmp"},color:"green"},{text:".",color:"green"},{score:{name:"#pd",objective:"fishpack.tmp"},color:"green"},{text:" kg",color:"green"},{text:"  |  server ",color:"dark_gray"},{score:{name:"#sk",objective:"fishpack.tmp"},color:"gold"},{text:".",color:"gold"},{score:{name:"#sd",objective:"fishpack.tmp"},color:"gold"},{text:" kg ",color:"gold"},{selector:"@a[scores={fishpack.hold_cod=1}]",color:"yellow"}]

# Salmon
scoreboard players operation #pk fishpack.tmp = @s fishpack.rec_salmon
scoreboard players operation #pk fishpack.tmp /= #1000 fishpack.const
scoreboard players operation #pd fishpack.tmp = @s fishpack.rec_salmon
scoreboard players operation #pd fishpack.tmp %= #1000 fishpack.const
scoreboard players operation #pd fishpack.tmp /= #100 fishpack.const
scoreboard players operation #sk fishpack.tmp = #server fishpack.rec_salmon
scoreboard players operation #sk fishpack.tmp /= #1000 fishpack.const
scoreboard players operation #sd fishpack.tmp = #server fishpack.rec_salmon
scoreboard players operation #sd fishpack.tmp %= #1000 fishpack.const
scoreboard players operation #sd fishpack.tmp /= #100 fishpack.const
execute unless score #server fishpack.rec_salmon matches 1.. run tellraw @s ["",{text:"  Salmon: ",color:"white"},{text:"no trophy caught yet",color:"dark_gray",italic:true}]
execute if score #server fishpack.rec_salmon matches 1.. unless score @s fishpack.rec_salmon matches 1.. run tellraw @s ["",{text:"  Salmon: ",color:"white"},{text:"you -",color:"gray"},{text:"  |  server ",color:"dark_gray"},{score:{name:"#sk",objective:"fishpack.tmp"},color:"gold"},{text:".",color:"gold"},{score:{name:"#sd",objective:"fishpack.tmp"},color:"gold"},{text:" kg ",color:"gold"},{selector:"@a[scores={fishpack.hold_salmon=1}]",color:"yellow"}]
execute if score #server fishpack.rec_salmon matches 1.. if score @s fishpack.rec_salmon matches 1.. run tellraw @s ["",{text:"  Salmon: ",color:"white"},{text:"you ",color:"gray"},{score:{name:"#pk",objective:"fishpack.tmp"},color:"green"},{text:".",color:"green"},{score:{name:"#pd",objective:"fishpack.tmp"},color:"green"},{text:" kg",color:"green"},{text:"  |  server ",color:"dark_gray"},{score:{name:"#sk",objective:"fishpack.tmp"},color:"gold"},{text:".",color:"gold"},{score:{name:"#sd",objective:"fishpack.tmp"},color:"gold"},{text:" kg ",color:"gold"},{selector:"@a[scores={fishpack.hold_salmon=1}]",color:"yellow"}]

# Tropical Fish
scoreboard players operation #pk fishpack.tmp = @s fishpack.rec_tropical
scoreboard players operation #pk fishpack.tmp /= #1000 fishpack.const
scoreboard players operation #pd fishpack.tmp = @s fishpack.rec_tropical
scoreboard players operation #pd fishpack.tmp %= #1000 fishpack.const
scoreboard players operation #pd fishpack.tmp /= #100 fishpack.const
scoreboard players operation #sk fishpack.tmp = #server fishpack.rec_tropical
scoreboard players operation #sk fishpack.tmp /= #1000 fishpack.const
scoreboard players operation #sd fishpack.tmp = #server fishpack.rec_tropical
scoreboard players operation #sd fishpack.tmp %= #1000 fishpack.const
scoreboard players operation #sd fishpack.tmp /= #100 fishpack.const
execute unless score #server fishpack.rec_tropical matches 1.. run tellraw @s ["",{text:"  Tropical Fish: ",color:"white"},{text:"no trophy caught yet",color:"dark_gray",italic:true}]
execute if score #server fishpack.rec_tropical matches 1.. unless score @s fishpack.rec_tropical matches 1.. run tellraw @s ["",{text:"  Tropical Fish: ",color:"white"},{text:"you -",color:"gray"},{text:"  |  server ",color:"dark_gray"},{score:{name:"#sk",objective:"fishpack.tmp"},color:"gold"},{text:".",color:"gold"},{score:{name:"#sd",objective:"fishpack.tmp"},color:"gold"},{text:" kg ",color:"gold"},{selector:"@a[scores={fishpack.hold_tropical=1}]",color:"yellow"}]
execute if score #server fishpack.rec_tropical matches 1.. if score @s fishpack.rec_tropical matches 1.. run tellraw @s ["",{text:"  Tropical Fish: ",color:"white"},{text:"you ",color:"gray"},{score:{name:"#pk",objective:"fishpack.tmp"},color:"green"},{text:".",color:"green"},{score:{name:"#pd",objective:"fishpack.tmp"},color:"green"},{text:" kg",color:"green"},{text:"  |  server ",color:"dark_gray"},{score:{name:"#sk",objective:"fishpack.tmp"},color:"gold"},{text:".",color:"gold"},{score:{name:"#sd",objective:"fishpack.tmp"},color:"gold"},{text:" kg ",color:"gold"},{selector:"@a[scores={fishpack.hold_tropical=1}]",color:"yellow"}]

# Pufferfish
scoreboard players operation #pk fishpack.tmp = @s fishpack.rec_puffer
scoreboard players operation #pk fishpack.tmp /= #1000 fishpack.const
scoreboard players operation #pd fishpack.tmp = @s fishpack.rec_puffer
scoreboard players operation #pd fishpack.tmp %= #1000 fishpack.const
scoreboard players operation #pd fishpack.tmp /= #100 fishpack.const
scoreboard players operation #sk fishpack.tmp = #server fishpack.rec_puffer
scoreboard players operation #sk fishpack.tmp /= #1000 fishpack.const
scoreboard players operation #sd fishpack.tmp = #server fishpack.rec_puffer
scoreboard players operation #sd fishpack.tmp %= #1000 fishpack.const
scoreboard players operation #sd fishpack.tmp /= #100 fishpack.const
execute unless score #server fishpack.rec_puffer matches 1.. run tellraw @s ["",{text:"  Pufferfish: ",color:"white"},{text:"no trophy caught yet",color:"dark_gray",italic:true}]
execute if score #server fishpack.rec_puffer matches 1.. unless score @s fishpack.rec_puffer matches 1.. run tellraw @s ["",{text:"  Pufferfish: ",color:"white"},{text:"you -",color:"gray"},{text:"  |  server ",color:"dark_gray"},{score:{name:"#sk",objective:"fishpack.tmp"},color:"gold"},{text:".",color:"gold"},{score:{name:"#sd",objective:"fishpack.tmp"},color:"gold"},{text:" kg ",color:"gold"},{selector:"@a[scores={fishpack.hold_puffer=1}]",color:"yellow"}]
execute if score #server fishpack.rec_puffer matches 1.. if score @s fishpack.rec_puffer matches 1.. run tellraw @s ["",{text:"  Pufferfish: ",color:"white"},{text:"you ",color:"gray"},{score:{name:"#pk",objective:"fishpack.tmp"},color:"green"},{text:".",color:"green"},{score:{name:"#pd",objective:"fishpack.tmp"},color:"green"},{text:" kg",color:"green"},{text:"  |  server ",color:"dark_gray"},{score:{name:"#sk",objective:"fishpack.tmp"},color:"gold"},{text:".",color:"gold"},{score:{name:"#sd",objective:"fishpack.tmp"},color:"gold"},{text:" kg ",color:"gold"},{selector:"@a[scores={fishpack.hold_puffer=1}]",color:"yellow"}]

# Fishing contest placings (unset scores show as 0)
scoreboard players add @s fishpack.wins_1 0
scoreboard players add @s fishpack.wins_2 0
scoreboard players add @s fishpack.wins_3 0
tellraw @s ["",{text:"  Fishing contests: ",color:"white"},{text:"1st ",color:"gold",bold:true},{score:{name:"@s",objective:"fishpack.wins_1"},color:"gold"},{text:"  2nd ",color:"white",bold:true},{score:{name:"@s",objective:"fishpack.wins_2"},color:"white"},{text:"  3rd ",color:"#cd7f32",bold:true},{score:{name:"@s",objective:"fishpack.wins_3"},color:"#cd7f32"}]
