scoreboard players operation *Temp CubeId = @s CubeNorthId
scoreboard players operation @s CubeNorthId = @s CubeDownId
scoreboard players operation @s CubeDownId = @s CubeSouthId
scoreboard players operation @s CubeSouthId = @s CubeUpId
scoreboard players operation @s CubeUpId = *Temp CubeId
execute if score *Temp BlockPurpose matches 4 run function meteor_miners:object/cube/rotate/x90/cube_force
function meteor_miners:object/cube/rotate/cube_post