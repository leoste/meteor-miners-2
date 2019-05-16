scoreboard players operation *Temp CubeId = @s CubeEastId
scoreboard players operation @s CubeEastId = @s CubeDownId
scoreboard players operation @s CubeDownId = @s CubeWestId
scoreboard players operation @s CubeWestId = @s CubeUpId
scoreboard players operation @s CubeUpId = *Temp CubeId
function meteor_miners:object/cube/rotate/cube_post