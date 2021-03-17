scoreboard players operation *TempRotater BlockId = @s BlockId
scoreboard players operation *TempRotater BlockData = @s BlockData
execute if score *TempRotater BlockData matches 0..2 run function meteor_miners:object/block/rocket_tiny/on_rotate/data0
execute if score *TempRotater BlockData matches 3 run function meteor_miners:object/block/rocket_tiny/on_rotate/data1