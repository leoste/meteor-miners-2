scoreboard players operation *Temp CubeId = @s CubeNorthId
scoreboard players operation @s CubeNorthId = @s CubeDownId
scoreboard players operation @s CubeDownId = @s CubeSouthId
scoreboard players operation @s CubeSouthId = @s CubeUpId
scoreboard players operation @s CubeUpId = *Temp CubeId
function meteor_miners:object/cube/rotate/cube_post