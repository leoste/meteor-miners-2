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
scoreboard players set *Temp CubeCoreMinXId -1
scoreboard players set *Temp CubeCoreMaxXId -1
scoreboard players set *Temp CubeCoreMinYId -1
scoreboard players set *Temp CubeCoreMaxYId -1
scoreboard players set *Temp CubeCoreMinZId -1
scoreboard players set *Temp CubeCoreMaxZId -1
scoreboard players operation *Temp CubeTotalWeight = @s CubeWeight
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=updatingcore] run function meteor_miners:object/cube/update_coreid/compare_side
scoreboard players operation @s CubeCoreMinX = *Temp CubeCoreMinX
scoreboard players operation @s CubeCoreMaxX = *Temp CubeCoreMaxX
scoreboard players operation @s CubeCoreMinY = *Temp CubeCoreMinY
scoreboard players operation @s CubeCoreMaxY = *Temp CubeCoreMaxY
scoreboard players operation @s CubeCoreMinZ = *Temp CubeCoreMinZ
scoreboard players operation @s CubeCoreMaxZ = *Temp CubeCoreMaxZ
scoreboard players operation @s CubeTotalWeight = *Temp CubeTotalWeight
execute unless score *Temp CubeCoreMinXId matches -1 run scoreboard players operation @s CubeCoreMinXId = *Temp CubeCoreMinXId
execute if score *Temp CubeCoreMinXId matches -1 run scoreboard players operation @s CubeCoreMinXId = @s CubeId
execute unless score *Temp CubeCoreMaxXId matches -1 run scoreboard players operation @s CubeCoreMaxXId = *Temp CubeCoreMaxXId
execute if score *Temp CubeCoreMaxXId matches -1 run scoreboard players operation @s CubeCoreMaxXId = @s CubeId
execute unless score *Temp CubeCoreMinYId matches -1 run scoreboard players operation @s CubeCoreMinYId = *Temp CubeCoreMinYId
execute if score *Temp CubeCoreMinYId matches -1 run scoreboard players operation @s CubeCoreMinYId = @s CubeId
execute unless score *Temp CubeCoreMaxYId matches -1 run scoreboard players operation @s CubeCoreMaxYId = *Temp CubeCoreMaxYId
execute if score *Temp CubeCoreMaxYId matches -1 run scoreboard players operation @s CubeCoreMaxYId = @s CubeId
execute unless score *Temp CubeCoreMinZId matches -1 run scoreboard players operation @s CubeCoreMinZId = *Temp CubeCoreMinZId
execute if score *Temp CubeCoreMinZId matches -1 run scoreboard players operation @s CubeCoreMinZId = @s CubeId
execute unless score *Temp CubeCoreMaxZId matches -1 run scoreboard players operation @s CubeCoreMaxZId = *Temp CubeCoreMaxZId
execute if score *Temp CubeCoreMaxZId matches -1 run scoreboard players operation @s CubeCoreMaxZId = @s CubeId