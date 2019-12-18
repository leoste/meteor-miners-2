tag @s remove updatingcore
scoreboard players operation *Temp CubeId = @s CubeId
scoreboard players operation *Temp CubeCoreId = @s CubeId
scoreboard players operation @s CubeCoreId = @s CubeId
scoreboard players set @s CubeCoreX 0
scoreboard players set @s CubeCoreY 0
scoreboard players set @s CubeCoreZ 0
scoreboard players set *Temp CubeCoreX 0
scoreboard players set *Temp CubeCoreY 0
scoreboard players set *Temp CubeCoreZ 0
scoreboard players set *Temp CubeCoreMinX 0
scoreboard players set *Temp CubeCoreMaxX 0
scoreboard players set *Temp CubeCoreMinY 0
scoreboard players set *Temp CubeCoreMaxY 0
scoreboard players set *Temp CubeCoreMinZ 0
scoreboard players set *Temp CubeCoreMaxZ 0
scoreboard players set *Temp CubeCoreMinXId -1
scoreboard players set *Temp CubeCoreMaxXId -1
scoreboard players set *Temp CubeCoreMinYId -1
scoreboard players set *Temp CubeCoreMaxYId -1
scoreboard players set *Temp CubeCoreMinZId -1
scoreboard players set *Temp CubeCoreMaxZId -1
scoreboard players operation *Temp CubeTotalWeight = @s CubeWeight
scoreboard players set *Temp CubeNorthForce 0
scoreboard players set *Temp CubeSouthForce 0
scoreboard players set *Temp CubeEastForce 0
scoreboard players set *Temp CubeWestForce 0
scoreboard players set *Temp CubeUpForce 0
scoreboard players set *Temp CubeDownForce 0
scoreboard players set *Temp CubeCoreSeatId -1

# this is to update stuff related to blocks, ik blocks is supposed to build upon cubes but at this point they're so intertwined it doesnt matter..
scoreboard players operation *Temp BlockStyle = @s BlockStyle
function meteor_miners:object/cube/update_coreid/tagged_block/core_block

# this is to determine if any blocks are connected to the core, if yes then we will lock it
scoreboard players set *TempCount Calc 0

execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=updatingcore] run function meteor_miners:object/cube/update_coreid/compare_side

scoreboard players operation *Temp BlockId = @s BlockId
execute if score *TempCount Calc matches 1.. as @e[type=minecraft:area_effect_cloud,name=cube] if score @s BlockId = *Temp BlockId run tag @s add lock
execute unless score *TempCount Calc matches 1.. as @e[type=minecraft:area_effect_cloud,name=cube] if score @s BlockId = *Temp BlockId run tag @s remove lock

scoreboard players operation @s CubeCoreMinX = *Temp CubeCoreMinX
scoreboard players operation @s CubeCoreMaxX = *Temp CubeCoreMaxX
scoreboard players operation @s CubeCoreMinY = *Temp CubeCoreMinY
scoreboard players operation @s CubeCoreMaxY = *Temp CubeCoreMaxY
scoreboard players operation @s CubeCoreMinZ = *Temp CubeCoreMinZ
scoreboard players operation @s CubeCoreMaxZ = *Temp CubeCoreMaxZ
scoreboard players operation @s CubeTotalWeight = *Temp CubeTotalWeight
scoreboard players operation @s CubeNorthForce = *Temp CubeNorthForce
scoreboard players operation @s CubeSouthForce = *Temp CubeSouthForce
scoreboard players operation @s CubeEastForce = *Temp CubeEastForce
scoreboard players operation @s CubeWestForce = *Temp CubeWestForce
scoreboard players operation @s CubeUpForce = *Temp CubeUpForce
scoreboard players operation @s CubeDownForce = *Temp CubeDownForce
scoreboard players operation @s CubeCoreSeatId = *Temp CubeCoreSeatId

execute unless score *Temp CubeCoreMinXId matches -1 run scoreboard players operation @s CubeCoreMinXId = *Temp CubeCoreMinXId
execute if score *Temp CubeCoreMinXId matches -1 run scoreboard players operation @s CubeCoreMinXId = @s CubeId
execute unless score *Temp CubeCoreMaxXId matches -1 run scoreboard players operation @s CubeCoreMaxXId = *Temp CubeCoreMaxXId
execute if score *Temp CubeCoreMaxXId matches -1 run scoreboard players operation @s CubeCoreMaxXId = @s CubeId
execute unless score *Temp CubeCoreMinYId matches -1 run scoreboard players operation @s CubeCoreMinYId = *Temp CubeCoreMinYId
execute if score *Temp CubeCoreMinYId matches -1 run scoreboard players operation @s CubeCoreMinYId = @s CubeId
execute unless score *Temp CubeCoreMaxYId matches -1 run scoreboard players operation @s CubeCoreMaxYId = *Temp CubeCoreMaxYId
execute if score *Temp CubeCoreMaxYId matches -1 run scoreboard players operation @s CubeCoreMaxYId = @s CubeId
execute unless score *Temp CubeCoreMinZId matches -1 run scoreboard players operation @s CubeCoreMinZId = *Temp CubeCoreMinZId
execute if score *Temp CubeCoreMinZId matches -1 run scoreboard players operation @s CubeCoreMinZId = @s CubeId
execute unless score *Temp CubeCoreMaxZId matches -1 run scoreboard players operation @s CubeCoreMaxZId = *Temp CubeCoreMaxZId
execute if score *Temp CubeCoreMaxZId matches -1 run scoreboard players operation @s CubeCoreMaxZId = @s CubeId


# find out MinR and MaxR

# absolute values
scoreboard players set *Temp CubeCoreMinX 0
scoreboard players set *Temp CubeCoreMinY 0
scoreboard players set *Temp CubeCoreMinZ 0
scoreboard players operation *Temp CubeCoreMinX -= @s CubeCoreMinX
scoreboard players operation *Temp CubeCoreMinY -= @s CubeCoreMinY
scoreboard players operation *Temp CubeCoreMinZ -= @s CubeCoreMinZ

scoreboard players operation *Temp CubeCoreMinR = *Temp CubeCoreMinX
execute if score *Temp CubeCoreMinR > *Temp CubeCoreMinY run scoreboard players operation *Temp CubeCoreMinR = *Temp CubeCoreMinY
execute if score *Temp CubeCoreMinR > *Temp CubeCoreMinZ run scoreboard players operation *Temp CubeCoreMinR = *Temp CubeCoreMinZ
execute if score *Temp CubeCoreMinR > *Temp CubeCoreMaxX run scoreboard players operation *Temp CubeCoreMinR = *Temp CubeCoreMaxX
execute if score *Temp CubeCoreMinR > *Temp CubeCoreMaxY run scoreboard players operation *Temp CubeCoreMinR = *Temp CubeCoreMaxY
execute if score *Temp CubeCoreMinR > *Temp CubeCoreMaxZ run scoreboard players operation *Temp CubeCoreMinR = *Temp CubeCoreMaxZ
scoreboard players operation @s CubeCoreMinR = *Temp CubeCoreMinR

scoreboard players operation *Temp CubeCoreMaxR = *Temp CubeCoreMinX
execute if score *Temp CubeCoreMaxR < *Temp CubeCoreMinY run scoreboard players operation *Temp CubeCoreMaxR = *Temp CubeCoreMinY
execute if score *Temp CubeCoreMaxR < *Temp CubeCoreMinZ run scoreboard players operation *Temp CubeCoreMaxR = *Temp CubeCoreMinZ
execute if score *Temp CubeCoreMaxR < *Temp CubeCoreMaxX run scoreboard players operation *Temp CubeCoreMaxR = *Temp CubeCoreMaxX
execute if score *Temp CubeCoreMaxR < *Temp CubeCoreMaxY run scoreboard players operation *Temp CubeCoreMaxR = *Temp CubeCoreMaxY
execute if score *Temp CubeCoreMaxR < *Temp CubeCoreMaxZ run scoreboard players operation *Temp CubeCoreMaxR = *Temp CubeCoreMaxZ
scoreboard players operation @s CubeCoreMaxR = *Temp CubeCoreMaxR