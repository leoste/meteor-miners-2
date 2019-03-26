scoreboard players operation @s CubeCoreXTemp = *Temp CubeCoreX
scoreboard players add *Temp CubeCoreX 1
function meteor_miners:object/cube/update_coreid/cube
scoreboard players operation *Temp CubeCoreX = @s CubeCoreXTemp