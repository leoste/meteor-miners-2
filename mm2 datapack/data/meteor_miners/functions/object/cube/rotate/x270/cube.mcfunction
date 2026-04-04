scoreboard players operation *Temp CubeId = @s CubeNorthId
scoreboard players operation @s CubeNorthId = @s CubeUpId
scoreboard players operation @s CubeUpId = @s CubeSouthId
scoreboard players operation @s CubeSouthId = @s CubeDownId
scoreboard players operation @s CubeDownId = *Temp CubeId
execute if score *Temp BlockPurpose matches 4 run function meteor_miners:object/cube/rotate/x270/cube_force
function meteor_miners:object/cube/rotate/cube_post