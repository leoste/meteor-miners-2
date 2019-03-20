tag @s remove connecting
scoreboard players operation @s CubeEastIdTemp = *Temp CubeEastId
scoreboard players operation @s CubeWestIdTemp = *Temp CubeWestId
scoreboard players operation @s CubeNorthIdTemp = *Temp CubeNorthId
scoreboard players operation @s CubeSouthIdTemp = *Temp CubeSouthId
scoreboard players operation @s CubeUpIdTemp = *Temp CubeUpId
scoreboard players operation @s CubeDownIdTemp = *Temp CubeDownId
scoreboard players operation *Temp CubeEastId = @s CubeEastId
scoreboard players operation *Temp CubeWestId = @s CubeWestId
scoreboard players operation *Temp CubeNorthId = @s CubeNorthId
scoreboard players operation *Temp CubeSouthId = @s CubeSouthId
scoreboard players operation *Temp CubeUpId = @s CubeUpId
scoreboard players operation *Temp CubeDownId = @s CubeDownId
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=connecting] run function meteor_miners:game/object/cube/connect/side
scoreboard players operation *Temp CubeEastId = @s CubeEastIdTemp
scoreboard players operation *Temp CubeWestId = @s CubeWestIdTemp
scoreboard players operation *Temp CubeNorthId = @s CubeNorthIdTemp
scoreboard players operation *Temp CubeSouthId = @s CubeSouthIdTemp
scoreboard players operation *Temp CubeUpId = @s CubeUpIdTemp
scoreboard players operation *Temp CubeDownId = @s CubeDownIdTemp