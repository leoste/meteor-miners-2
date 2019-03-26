scoreboard players operation *Temp CubeCoreX = @s CubeCoreX
scoreboard players operation *Temp CubeCoreY = @s CubeCoreY
scoreboard players operation *Temp CubeId = @s CubeId
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=potential_from] if score @s CubeCoreX = *Temp CubeCoreX if score @s CubeCoreY = *Temp CubeCoreY run function meteor_miners:object/cube/update_connection_northsouth/new_cube
execute unless score *Temp CubeId = @s CubeId run scoreboard players operation @s CubeNorthId = *Temp CubeId