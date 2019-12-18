# calculate radius of curve
scoreboard players operation *Temp1 Calc = @s CubeStrSpeed
scoreboard players operation *Temp1 Calc *= *360/2PI Constant
scoreboard players operation *Temp1 Calc /= @s CubeAngSpeed

# calculate sin and cos
scoreboard players operation *Input1 MathsIO = @s CubeAngSpeed
function meteor_miners:maths/calculate/sin_and_cos_1m

scoreboard players operation *TempX1 Calc = *Output1 MathsIO
scoreboard players operation *TempX1 Calc *= *Temp1 Calc
scoreboard players operation *TempX1 Calc /= *1000000 Constant

function meteor_miners:maths/calculate/sin_and_cos

scoreboard players operation *Temp2 Calc = *Output2 MathsIO
scoreboard players operation *Temp2 Calc *= *Temp1 Calc
scoreboard players operation *Temp2 Calc /= *1000 Constant
scoreboard players operation *TempZ1 Calc = *Temp1 Calc
scoreboard players operation *TempZ1 Calc -= *Temp2 Calc

scoreboard players operation *TempY1 Calc = @s CubeStrSpeed