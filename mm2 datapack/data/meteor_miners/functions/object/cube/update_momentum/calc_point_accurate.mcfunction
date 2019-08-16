# calculate radius of curve
scoreboard players operation *Temp1 Calc = @s CubeStrSpeed
scoreboard players operation *Temp1 Calc *= *360/2PI Constant
scoreboard players operation *Temp1 Calc /= @s CubeAngSpeed

# calculate sin and cos
scoreboard players operation *Input1 MathsIO = @s CubeAngSpeed
function meteor_miners:maths/calculate/sin_and_cos_1m

scoreboard players operation *TempX Calc = *Output1 MathsIO
scoreboard players operation *TempX Calc *= *Temp1 Calc
scoreboard players operation *TempX Calc /= *1000000 Constant

function meteor_miners:maths/calculate/sin_and_cos

scoreboard players operation *Temp2 Calc = *Output2 MathsIO
scoreboard players operation *Temp2 Calc *= *Temp1 Calc
scoreboard players operation *Temp2 Calc /= *1000 Constant
scoreboard players operation *TempY Calc = *Temp1 Calc
scoreboard players operation *TempY Calc -= *Temp2 Calc

scoreboard players operation *Temp1 test = *Temp1 Calc
scoreboard players operation *TempX test = *TempX Calc
scoreboard players operation *TempY test = *TempY Calc