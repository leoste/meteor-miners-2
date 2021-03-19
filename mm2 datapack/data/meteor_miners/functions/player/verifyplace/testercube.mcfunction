scoreboard players operation *TempVerifyT CubeCoreX = @s CubeCoreX
scoreboard players operation *TempVerifyT CubeCoreY = @s CubeCoreY
scoreboard players operation *TempVerifyT CubeCoreZ = @s CubeCoreZ
execute as @e[type=minecraft:area_effect_cloud,tag=cube] if score @s CubeCoreId = *TempVerify ToolBlockCubeId run function meteor_miners:player/verifyplace/testablecube