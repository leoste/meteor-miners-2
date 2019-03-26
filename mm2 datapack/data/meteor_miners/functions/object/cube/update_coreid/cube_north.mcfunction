scoreboard players operation @s CubeCoreZTemp = *Temp CubeCoreZ
scoreboard players add *Temp CubeCoreZ 1
function meteor_miners:object/cube/update_coreid/cube
scoreboard players operation *Temp CubeCoreZ = @s CubeCoreZTemp