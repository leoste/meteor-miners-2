scoreboard players operation @s CubeIdTemp = *Temp CubeId

execute if score @s CubeWestId = @s CubeIdTemp run function meteor_miners:object/block/disconnect/rescan/recurse
execute if score @s CubeEastId = @s CubeIdTemp run function meteor_miners:object/block/disconnect/rescan/recurse
execute if score @s CubeUpId = @s CubeIdTemp run function meteor_miners:object/block/disconnect/rescan/recurse
execute if score @s CubeDownId = @s CubeIdTemp run function meteor_miners:object/block/disconnect/rescan/recurse
execute if score @s CubeNorthId = @s CubeIdTemp run function meteor_miners:object/block/disconnect/rescan/recurse
execute if score @s CubeSouthId = @s CubeIdTemp run function meteor_miners:object/block/disconnect/rescan/recurse

scoreboard players operation *Temp CubeId = @s CubeIdTemp