scoreboard players operation *Temp CubeCoreX = @s CubeCoreX
scoreboard players operation *Temp CubeCoreY = @s CubeCoreY
scoreboard players operation *Temp CubeCoreZ = @s CubeCoreZ

scoreboard players operation *TempWest CubeId = @s CubeId
scoreboard players operation *TempEast CubeId = @s CubeId
scoreboard players operation *TempDown CubeId = @s CubeId
scoreboard players operation *TempUp CubeId = @s CubeId
scoreboard players operation *TempNorth CubeId = @s CubeId
scoreboard players operation *TempSouth CubeId = @s CubeId

scoreboard players operation *TempWest CubeCoreX = *Temp CubeCoreX
scoreboard players remove *TempWest CubeCoreX 1
scoreboard players operation *TempEast CubeCoreX = *Temp CubeCoreX
scoreboard players add *TempEast CubeCoreX 1
scoreboard players operation *TempDown CubeCoreY = *Temp CubeCoreY
scoreboard players add *TempDown CubeCoreY 1
scoreboard players operation *TempUp CubeCoreY = *Temp CubeCoreY
scoreboard players remove *TempUp CubeCoreY 1
scoreboard players operation *TempNorth CubeCoreZ = *Temp CubeCoreZ
scoreboard players remove *TempNorth CubeCoreZ 1
scoreboard players operation *TempSouth CubeCoreZ = *Temp CubeCoreZ
scoreboard players add *TempSouth CubeCoreZ 1

execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=potential_from] run function meteor_miners:object/cube/connect/compare_cube

execute unless score *TempWest CubeId = @s CubeId run scoreboard players operation @s CubeWestId = *TempWest CubeId
execute unless score *TempEast CubeId = @s CubeId run scoreboard players operation @s CubeEastId = *TempEast CubeId
execute unless score *TempDown CubeId = @s CubeId run scoreboard players operation @s CubeDownId = *TempDown CubeId
execute unless score *TempUp CubeId = @s CubeId run scoreboard players operation @s CubeUpId = *TempUp CubeId
execute unless score *TempNorth CubeId = @s CubeId run scoreboard players operation @s CubeNorthId = *TempNorth CubeId
execute unless score *TempSouth CubeId = @s CubeId run scoreboard players operation @s CubeSouthId = *TempSouth CubeId