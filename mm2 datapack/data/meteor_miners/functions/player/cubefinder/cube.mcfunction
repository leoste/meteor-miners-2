# get absolute values
scoreboard players set *TempX Calc 0
execute if score *TempX Find matches 0.. run scoreboard players operation *TempX Calc += *TempX Find
execute if score *TempX Find matches ..-1 run scoreboard players operation *TempX Calc -= *TempX Find
scoreboard players set *TempY Calc 0
execute if score *TempY Find matches 0.. run scoreboard players operation *TempY Calc += *TempY Find
execute if score *TempY Find matches ..-1 run scoreboard players operation *TempY Calc -= *TempY Find
scoreboard players set *TempZ Calc 0
execute if score *TempZ Find matches 0.. run scoreboard players operation *TempZ Calc += *TempZ Find
execute if score *TempZ Find matches ..-1 run scoreboard players operation *TempZ Calc -= *TempZ Find

execute if score *TempX Find matches 0.. if score *TempX Calc > *TempY Calc if score *TempX Calc > *TempZ Calc run scoreboard players set *Temp FindCubeSide 0
execute if score *TempX Find matches ..-1 if score *TempX Calc > *TempY Calc if score *TempX Calc > *TempZ Calc run scoreboard players set *Temp FindCubeSide 1
execute if score *TempY Find matches 0.. if score *TempY Calc > *TempX Calc if score *TempY Calc > *TempZ Calc run scoreboard players set *Temp FindCubeSide 3
execute if score *TempY Find matches ..-1 if score *TempY Calc > *TempX Calc if score *TempY Calc > *TempZ Calc run scoreboard players set *Temp FindCubeSide 2
execute if score *TempZ Find matches 0.. if score *TempZ Calc > *TempX Calc if score *TempZ Calc > *TempY Calc run scoreboard players set *Temp FindCubeSide 4
execute if score *TempZ Find matches ..-1 if score *TempZ Calc > *TempX Calc if score *TempZ Calc > *TempY Calc run scoreboard players set *Temp FindCubeSide 5

scoreboard players operation *Temp FindCubeId = @s CubeId
#execute at @s run particle minecraft:angry_villager ^ ^ ^ 0.2 0.2 0.2 0.01 1

scoreboard players operation *X debug = *TempX Find
scoreboard players operation *Y debug = *TempY Find
scoreboard players operation *Z debug = *TempZ Find
scoreboard players operation *Side debug = *Temp FindCubeSide