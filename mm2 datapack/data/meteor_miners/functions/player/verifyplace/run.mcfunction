scoreboard players operation *TempVerify ToolBlockCubeId = @s ToolBlockCubeId
scoreboard players operation *TempVerify ToolBlockId = @s ToolBlockId

# get coordinates from cube that we want to connect to
execute as @e[type=minecraft:area_effect_cloud,tag=cube] if score @s CubeId = *Temp FindCubeId run function meteor_miners:player/verifyplace/findcube
# offset according to found side to get potential position of nearest cube
execute if score *Temp FindCubeSide matches 0 run scoreboard players add *TempVerify CubeCoreX 1
execute if score *Temp FindCubeSide matches 1 run scoreboard players remove *TempVerify CubeCoreX 1
execute if score *Temp FindCubeSide matches 2 run scoreboard players remove *TempVerify CubeCoreY 1
execute if score *Temp FindCubeSide matches 3 run scoreboard players add *TempVerify CubeCoreY 1
execute if score *Temp FindCubeSide matches 4 run scoreboard players add *TempVerify CubeCoreZ 1
execute if score *Temp FindCubeSide matches 5 run scoreboard players remove *TempVerify CubeCoreZ 1
# offset according to placable block to get potential position of core (0,0). in other words, we now have usable values to test for cube overlap
execute as @e[type=minecraft:area_effect_cloud,tag=cube] if score @s CubeId = *TempVerify ToolBlockCubeId run function meteor_miners:player/verifyplace/toolcube

# assume that its possible to connect. if value is changed to -1, then its not possible to connect
scoreboard players set *TempVerify Calc 1
execute as @e[type=minecraft:area_effect_cloud,tag=cube] if score @s CubeCoreId = *TempVerify CubeCoreId run function meteor_miners:player/verifyplace/testercube