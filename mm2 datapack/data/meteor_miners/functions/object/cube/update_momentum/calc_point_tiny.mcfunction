# this method produces very rough results and isnt the right calculation but its close enough
# i do this here because the radius gets very high and calculations get too inaccurate

scoreboard players operation *Input1 MathsIO = @s CubeAngSpeed
function meteor_miners:maths/calculate/sin_and_cos_1m

scoreboard players operation *TempX Calc = *Output2 MathsIO
scoreboard players operation *TempX Calc /= *1000 Constant

scoreboard players operation *TempY Calc = *Output1 MathsIO
scoreboard players operation *TempY Calc /= *1000 Constant
scoreboard players operation *TempY Calc /= *2 Constant

scoreboard players operation *Temp1 test = *Temp1 Calc
scoreboard players operation *TempX test = *TempX Calc
scoreboard players operation *TempY test = *TempY Calc