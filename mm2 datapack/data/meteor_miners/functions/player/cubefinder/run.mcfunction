# 6 blocks or 384 1/64-nths
scoreboard players set *Temp FindDistance 384
scoreboard players set *Temp FindCubeId -1
scoreboard players set *Temp FindCubeSide -1
execute store result score *TempRotY Find run data get entity @s Rotation[0] 1000
execute store result score *TempRotX Find run data get entity @s Rotation[1] 1000

# find two angles' sin and cos
scoreboard players operation *Input1 MathsIO = *TempRotY Find
function maths:calculate/sin_and_cos
scoreboard players operation *TempYSin Calc = *Output1 MathsIO
scoreboard players operation *TempYCos Calc = *Output2 MathsIO
scoreboard players operation *Input1 MathsIO = *TempRotX Find
function maths:calculate/sin_and_cos
scoreboard players operation *TempXSin Calc = *Output1 MathsIO
scoreboard players operation *TempXCos Calc = *Output2 MathsIO

# x step
scoreboard players operation *Temp Calc = *TempYSin Calc
scoreboard players operation *Temp Calc *= *TempXCos Calc
scoreboard players operation *Temp Calc /= *1000 Constant
scoreboard players set *TempXStep Find 0
scoreboard players operation *TempXStep Find -= *Temp Calc

# y step
scoreboard players operation *Temp Calc = *TempXSin Calc
scoreboard players set *TempYStep Find 0
scoreboard players operation *TempYStep Find -= *Temp Calc

# z step
scoreboard players operation *Temp Calc = *TempYCos Calc
scoreboard players operation *Temp Calc *= *TempXCos Calc
scoreboard players operation *Temp Calc /= *1000 Constant
scoreboard players operation *TempZStep Find = *Temp Calc

execute at @s anchored eyes rotated as @s run function meteor_miners:player/cubefinder/recurse
# execute as @e[type=minecraft:area_effect_cloud,name=cube] if score @s CubeId = *Temp FindCubeId at @s run particle minecraft:campfire_cosy_smoke ^ ^ ^ 0 0 0 0.1 20