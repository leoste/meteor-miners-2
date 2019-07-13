scoreboard players operation *Temp CubeWestId = @s CubeWestId
scoreboard players operation *Temp CubeEastId = @s CubeEastId
scoreboard players operation *Temp CubeUpId = @s CubeUpId
scoreboard players operation *Temp CubeDownId = @s CubeDownId
scoreboard players operation *Temp CubeNorthId = @s CubeNorthId
scoreboard players operation *Temp CubeSouthId = @s CubeSouthId

scoreboard players operation *Temp CubeCoreId = @s CubeCoreId

tag @s add updatingcore

execute as @e[type=minecraft:area_effect_cloud,name=cube] unless score @s BlockId = *Temp BlockId if score @s CubeCoreId = *Temp CubeCoreId run function meteor_miners:object/block/disconnect/cube_disconnecting

execute if score *Temp CubeWestId matches -1 run scoreboard players set @s CubeWestId -1
execute if score *Temp CubeEastId matches -1 run scoreboard players set @s CubeEastId -1
execute if score *Temp CubeUpId matches -1 run scoreboard players set @s CubeUpId -1
execute if score *Temp CubeDownId matches -1 run scoreboard players set @s CubeDownId -1
execute if score *Temp CubeNorthId matches -1 run scoreboard players set @s CubeNorthId -1
execute if score *Temp CubeSouthId matches -1 run scoreboard players set @s CubeSouthId -1