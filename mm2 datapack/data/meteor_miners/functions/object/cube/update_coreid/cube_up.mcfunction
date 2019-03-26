scoreboard players operation @s CubeCoreYTemp = *Temp CubeCoreY
scoreboard players remove *Temp CubeCoreY 1
function meteor_miners:object/cube/update_coreid/cube
scoreboard players operation *Temp CubeCoreY = @s CubeCoreYTemp