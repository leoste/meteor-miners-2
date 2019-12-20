# something to tp blocks that need to do so
scoreboard players operation *Temp ToolBlockCubeId = @s ToolBlockCubeId
scoreboard players operation *Temp ToolBlockId = @s ToolBlockId
function meteor_miners:player/cubefinder/run
execute if score *Temp FindCubeId matches -1 run function meteor_miners:player/tools/grab/drop
execute unless score *Temp FindCubeId matches -1 run function meteor_miners:player/tools/grab/try_place