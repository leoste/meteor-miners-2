scoreboard players operation *TempRotater BlockId = @s BlockId
scoreboard players operation *TempRotater BlockData = @s BlockData
execute if score *TempRotater BlockData matches 0 run function meteor_miners:object/block/medium/on_rotate/data0
execute if score *TempRotater BlockData matches 1 run function meteor_miners:object/block/medium/on_rotate/data1
execute if score *TempRotater BlockData matches 2 run function meteor_miners:object/block/medium/on_rotate/data2