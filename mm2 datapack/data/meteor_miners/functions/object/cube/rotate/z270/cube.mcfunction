scoreboard players operation *Temp CubeId = @s CubeEastId
scoreboard players operation @s CubeEastId = @s CubeDownId
scoreboard players operation @s CubeDownId = @s CubeWestId
scoreboard players operation @s CubeWestId = @s CubeUpId
scoreboard players operation @s CubeUpId = *Temp CubeId
execute if score *Temp BlockPurpose matches 4 run function meteor_miners:object/cube/rotate/z270/cube_force
function meteor_miners:object/cube/rotate/cube_post