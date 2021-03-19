execute if score *Temp FindCubeSide matches 0 run scoreboard players operation *TempVerify CubeCoreX -= @s CubeCoreMinX
execute if score *Temp FindCubeSide matches 1 run scoreboard players operation *TempVerify CubeCoreX -= @s CubeCoreMaxX
execute if score *Temp FindCubeSide matches 2 run scoreboard players operation *TempVerify CubeCoreY -= @s CubeCoreMaxY
execute if score *Temp FindCubeSide matches 3 run scoreboard players operation *TempVerify CubeCoreY -= @s CubeCoreMinY
execute if score *Temp FindCubeSide matches 4 run scoreboard players operation *TempVerify CubeCoreZ -= @s CubeCoreMinZ
execute if score *Temp FindCubeSide matches 5 run scoreboard players operation *TempVerify CubeCoreZ -= @s CubeCoreMaxZ