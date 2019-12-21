scoreboard players operation *Temp BlockId = @s BlockId
scoreboard players operation *Temp BlockData = @s BlockData
execute if score *Temp BlockData matches 0 run function meteor_miners:object/block/rocket_small/on_rotate/data0
execute if score *Temp BlockData matches 1 run function meteor_miners:object/block/rocket_small/on_rotate/data1