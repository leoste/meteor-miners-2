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

scoreboard players set @s CubeStrForce 0
scoreboard players set @s CubeAngForce 0
scoreboard players set @s CubeStrSpeed 0
scoreboard players set @s CubeAngSpeed 0
scoreboard players set @s CubeWeight 1
scoreboard players set @s CubeTotalWeight 1