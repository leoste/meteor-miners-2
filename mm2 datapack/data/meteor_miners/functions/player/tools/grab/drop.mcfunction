scoreboard players operation *Temp BlockId = @s ToolBlockId
function meteor_miners:player/tools/block/lock/remove
scoreboard players set @s ToolBlockState 0
scoreboard players set @s ToolBlockId -1
scoreboard players set @s ToolBlockCubeId -1