tag @s remove updatingcore
scoreboard players operation *Temp CubeId = @s CubeId
scoreboard players operation *Temp CubeCoreId = @s CubeId
scoreboard players operation @s CubeCoreId = @s CubeId
scoreboard players set @s CubeCoreX 0
scoreboard players set @s CubeCoreY 0
scoreboard players set @s CubeCoreZ 0
scoreboard players set *Temp CubeCoreX 0
scoreboard players set *Temp CubeCoreY 0
scoreboard players set *Temp CubeCoreZ 0
scoreboard players set *Temp CubeCoreMinX 0
scoreboard players set *Temp CubeCoreMaxX 0
scoreboard players set *Temp CubeCoreMinY 0
scoreboard players set *Temp CubeCoreMaxY 0
scoreboard players set *Temp CubeCoreMinZ 0
scoreboard players set *Temp CubeCoreMaxZ 0
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=updatingcore] run function meteor_miners:object/cube/update_coreid/compare_side
scoreboard players operation @s CubeCoreMinX = *Temp CubeCoreMinX
scoreboard players operation @s CubeCoreMaxX = *Temp CubeCoreMaxX
scoreboard players operation @s CubeCoreMinY = *Temp CubeCoreMinY
scoreboard players operation @s CubeCoreMaxY = *Temp CubeCoreMaxY
scoreboard players operation @s CubeCoreMinZ = *Temp CubeCoreMinZ
scoreboard players operation @s CubeCoreMaxZ = *Temp CubeCoreMaxZ