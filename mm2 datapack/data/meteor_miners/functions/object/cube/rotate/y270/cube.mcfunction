scoreboard players operation *Temp CubeId = @s CubeNorthId
scoreboard players operation @s CubeNorthId = @s CubeEastId
scoreboard players operation @s CubeEastId = @s CubeSouthId
scoreboard players operation @s CubeSouthId = @s CubeWestId
scoreboard players operation @s CubeWestId = *Temp CubeId
execute if score *Temp BlockPurpose matches 4 run function meteor_miners:object/cube/rotate/y270/cube_force
function meteor_miners:object/cube/rotate/cube_post