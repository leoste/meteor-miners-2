scoreboard players operation *TempX Calc = *Output1 MathsIO
scoreboard players operation *TempX Calc *= *Temp1 Calc
scoreboard players operation *TempX Calc /= *1000 Constant

scoreboard players operation *Temp2 Calc = *Output2 MathsIO
scoreboard players operation *Temp2 Calc *= *Temp1 Calc
scoreboard players operation *Temp2 Calc /= *1000 Constant
scoreboard players operation *TempY Calc = *Temp1 Calc
scoreboard players operation *TempY Calc -= *Temp2 Calc