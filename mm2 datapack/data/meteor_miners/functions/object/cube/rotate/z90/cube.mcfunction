scoreboard players operation *Temp CubeId = @s CubeWestId
scoreboard players operation @s CubeWestId = @s CubeDownId
scoreboard players operation @s CubeDownId = @s CubeEastId
scoreboard players operation @s CubeEastId = @s CubeUpId
scoreboard players operation @s CubeUpId = *Temp CubeId
execute if score *Temp BlockPurpose matches 4 run function meteor_miners:object/cube/rotate/z90/cube_force
function meteor_miners:object/cube/rotate/cube_post