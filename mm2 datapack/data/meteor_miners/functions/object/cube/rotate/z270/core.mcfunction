function meteor_miners:object/cube/rotate/core_pre
execute as @e[type=minecraft:area_effect_cloud,name=cube] run execute if score @s CubeCoreId = *Temp CubeCoreId run function meteor_miners:object/cube/rotate/z270/cube
function meteor_miners:object/cube/rotate/core_post