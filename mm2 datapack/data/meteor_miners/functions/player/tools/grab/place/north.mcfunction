execute as @e[type=minecraft:area_effect_cloud,name=cube] if score @s CubeId = *Temp ToolBlockCubeId run scoreboard players operation *Temp CubeId = @s CubeCoreMinZId
execute as @e[type=minecraft:area_effect_cloud,name=cube] if score @s CubeId = *Temp CubeId run tag @s add connect_from
function meteor_miners:object/cube/connect/run/southnorth