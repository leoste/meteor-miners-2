# this method produces very rough results and isnt the right calculation but its close enough
# i do this here because the radius gets very high and calculations get too inaccurate

scoreboard players operation *Input1 MathsIO = @s CubeAngSpeed
function meteor_miners:maths/calculate/sin_and_cos_1m

scoreboard players operation *TempX1 Calc = *Output2 MathsIO
scoreboard players operation *TempX1 Calc *= @s CubeStrSpeed
scoreboard players operation *TempX1 Calc /= *1000000 Constant

scoreboard players operation *TempZ1 Calc = *Output1 MathsIO
scoreboard players operation *TempZ1 Calc *= @s CubeStrSpeed
scoreboard players operation *TempZ1 Calc /= *1000000 Constant
scoreboard players operation *TempZ1 Calc /= *2 Constant

scoreboard players operation *TempY1 Calc = @s CubeStrSpeed