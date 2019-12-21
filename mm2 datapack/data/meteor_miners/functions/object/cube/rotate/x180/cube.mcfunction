scoreboard players operation *Temp CubeId = @s CubeNorthId
scoreboard players operation @s CubeNorthId = @s CubeSouthId
scoreboard players operation @s CubeSouthId = *Temp CubeId
scoreboard players operation *Temp CubeId = @s CubeUpId
scoreboard players operation @s CubeUpId = @s CubeDownId
scoreboard players operation @s CubeDownId = @s CubeUpId
execute if score *Temp BlockPurpose matches 4 run function meteor_miners:object/cube/rotate/x180/cube_force
function meteor_miners:object/cube/rotate/cube_post