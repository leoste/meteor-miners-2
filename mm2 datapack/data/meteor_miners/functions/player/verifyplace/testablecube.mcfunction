scoreboard players operation *TempVerifyC CubeCoreX = @s CubeCoreX
scoreboard players operation *TempVerifyC CubeCoreY = @s CubeCoreY
scoreboard players operation *TempVerifyC CubeCoreZ = @s CubeCoreZ
scoreboard players operation *TempVerifyC CubeCoreX += *TempVerify CubeCoreX
scoreboard players operation *TempVerifyC CubeCoreY += *TempVerify CubeCoreY
scoreboard players operation *TempVerifyC CubeCoreZ += *TempVerify CubeCoreZ
execute if score *TempVerifyC CubeCoreX = *TempVerifyT CubeCoreX if score *TempVerifyC CubeCoreY = *TempVerifyT CubeCoreY if score *TempVerifyC CubeCoreZ = *TempVerifyT CubeCoreZ run scoreboard players set *TempVerify Calc -1