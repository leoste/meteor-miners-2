scoreboard players operation *Temp BlockId = @s BlockId
scoreboard players operation *Temp BlockData = @s BlockData
execute if score *Temp BlockData matches 0..2 run function meteor_miners:object/block/corner/on_rotate/data0
execute if score *Temp BlockData matches 3 run function meteor_miners:object/block/corner/on_rotate/data1
execute if score *Temp BlockData matches 4..6 run function meteor_miners:object/block/corner/on_rotate/data0
execute if score *Temp BlockData matches 7 run function meteor_miners:object/block/corner/on_rotate/data2