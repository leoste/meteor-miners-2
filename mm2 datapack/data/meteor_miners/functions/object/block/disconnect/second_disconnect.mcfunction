scoreboard players operation *Temp BlockId = @s BlockId
scoreboard players operation *Temp CubeCoreId = @s CubeCoreId
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=disconnecting] if score @s BlockId = *Temp BlockId run function meteor_miners:object/block/disconnect/cube