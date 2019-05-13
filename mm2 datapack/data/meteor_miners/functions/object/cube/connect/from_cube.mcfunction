tag @s add updatingcore
tag @s add potential_from
#execute if entity @s[tag=core] run tag @s remove core
scoreboard players operation @s CubeCoreX += *Temp CubeCoreX
scoreboard players operation @s CubeCoreY += *Temp CubeCoreY
scoreboard players operation @s CubeCoreZ += *Temp CubeCoreZ
scoreboard players operation @s CubeCoreId = *Temp1 CubeCoreId