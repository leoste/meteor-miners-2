summon minecraft:area_effect_cloud ~ ~ ~ {CustomName:"\"findray\"",Age:1,Duration:-1}
execute as @e[type=minecraft:area_effect_cloud,name=findray,limit=1,distance=..1] at @s run function meteor_miners:player/cubefinder/ray
execute store result score *TempCubeX Find run data get entity @s Pos[0] 1000
execute store result score *TempCubeY Find run data get entity @s Pos[1] 1000
execute store result score *TempCubeZ Find run data get entity @s Pos[2] 1000
scoreboard players operation *TempRayX Find -= *TempCubeX Find
scoreboard players operation *TempRayY Find -= *TempCubeY Find
scoreboard players operation *TempRayZ Find -= *TempCubeZ Find

execute store result score *Input1 MathsIO run data get entity @s Rotation[0] 1000
function maths:calculate/sin_and_cos
scoreboard players operation *TempSin Calc = *Output1 MathsIO
scoreboard players operation *TempCos Calc = *Output2 MathsIO

scoreboard players operation *TempX Calc = *TempRayX Find
scoreboard players operation *TempX Calc *= *TempCos Calc
scoreboard players operation *TempX Calc /= *1000 Constant
scoreboard players operation *Temp Calc = *TempRayZ Find
scoreboard players operation *Temp Calc *= *TempSin Calc
scoreboard players operation *Temp Calc /= *1000 Constant
scoreboard players operation TempX Calc -= *Temp Calc
scoreboard players operation *TempY Calc = *TempRayY Find
scoreboard players operation *TempZ Calc = *TempRayZ Find
scoreboard players operation *TempZ Calc *= *TempCos Calc
scoreboard players operation *TempZ Calc /= *1000 Constant
scoreboard players operation *Temp Calc = *TempRayX Find
scoreboard players operation *Temp Calc *= *TempSin Calc
scoreboard players operation *Temp Calc /= *1000 Constant
scoreboard players operation TempZ Calc -= *Temp Calc

execute store result score *Input1 MathsIO run data get entity @s Rotation[1] 1000
function maths:calculate/sin_and_cos
scoreboard players operation *TempSin Calc = *Output1 MathsIO
scoreboard players operation *TempCos Calc = *Output2 MathsIO

scoreboard players operation *TempCastX Find = *TempX Calc
scoreboard players operation *TempCastX Find *= *TempCos Calc
scoreboard players operation *TempCastX Find /= *1000 Constant
scoreboard players operation *TempCastX Find += *TempCubeX Find
scoreboard players operation *Temp Calc = *TempY Calc
scoreboard players operation *Temp Calc *= *TempSin Calc
scoreboard players operation *Temp Calc /= *1000 Constant
scoreboard players operation *TempCastX Find -= *Temp Calc
scoreboard players operation *TempCastY Find = *TempY Calc
scoreboard players operation *TempCastY Find += *TempCubeY Find
scoreboard players operation *TempCastY Find *= *TempCos Calc
scoreboard players operation *TempCastY Find /= *1000 Constant
scoreboard players operation *Temp Calc = *TempX Calc
scoreboard players operation *Temp Calc *= *TempSin Calc
scoreboard players operation *Temp Calc /= *1000 Constant
scoreboard players operation *TempCastY Find -= *Temp Calc
scoreboard players operation *TempCastZ Find = *TempZ Calc
scoreboard players operation *TempCastZ Find += *TempCubeZ Find

scoreboard players set *Temp FindCubeId 0