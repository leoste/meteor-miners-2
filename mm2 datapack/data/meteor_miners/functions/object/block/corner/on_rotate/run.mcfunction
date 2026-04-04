scoreboard players operation *TempRotater BlockId = @s BlockId
scoreboard players operation *TempRotater BlockData = @s BlockData
execute if score *TempRotater BlockData matches 0..2 run function meteor_miners:object/block/corner/on_rotate/data0
execute if score *TempRotater BlockData matches 3 run function meteor_miners:object/block/corner/on_rotate/data1
execute if score *TempRotater BlockData matches 4..6 run function meteor_miners:object/block/corner/on_rotate/data0
execute if score *TempRotater BlockData matches 7 run function meteor_miners:object/block/corner/on_rotate/data2