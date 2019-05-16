scoreboard players operation *Temp CubeId = @s CubeNorthId
scoreboard players operation @s CubeNorthId = @s CubeUpId
scoreboard players operation @s CubeUpId = @s CubeSouthId
scoreboard players operation @s CubeSouthId = @s CubeDownId
scoreboard players operation @s CubeDownId = *Temp CubeId
function meteor_miners:object/cube/rotate/cube_post