scoreboard players operation @s CubeId = *Counter CubeId
scoreboard players operation @s CubeCoreId = @s CubeId
data merge entity @s {CustomName:"\"cube\""}
scoreboard players add *Counter CubeId 1

scoreboard players set @s CubeNorthId -1
scoreboard players set @s CubeSouthId -1
scoreboard players set @s CubeWestId -1
scoreboard players set @s CubeEastId -1
scoreboard players set @s CubeUpId -1
scoreboard players set @s CubeDownId -1