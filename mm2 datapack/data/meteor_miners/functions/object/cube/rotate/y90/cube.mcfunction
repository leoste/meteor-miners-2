scoreboard players operation *Temp CubeId = @s CubeNorthId
scoreboard players operation @s CubeNorthId = @s CubeWestId
scoreboard players operation @s CubeWestId = @s CubeSouthId
scoreboard players operation @s CubeSouthId = @s CubeEastId
scoreboard players operation @s CubeEastId = *Temp CubeId
function meteor_miners:object/cube/rotate/cube_post