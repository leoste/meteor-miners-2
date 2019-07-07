scoreboard players operation @s ToolBlockCubeId = *Temp CubeId
scoreboard players operation @s ToolBlockId = *Temp BlockId
scoreboard players set @s ToolBlockState 1
execute if score *Temp CubeId = *Temp CubeCoreId run function meteor_miners:player/tools/grab/grab_loose
execute unless score *Temp CubeId = *Temp CubeCoreId run function meteor_miners:player/tools/grab/grab_connected