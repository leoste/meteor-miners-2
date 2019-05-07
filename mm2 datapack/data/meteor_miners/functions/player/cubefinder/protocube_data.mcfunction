execute store result score *TempCubeX Find run data get entity @s Pos[0] 1000
execute store result score *TempCubeY Find run data get entity @s Pos[1] 1000
execute store result score *TempCubeZ Find run data get entity @s Pos[2] 1000
execute store result score *Input1 MathsIO run data get entity @s Rotation[0] 1000
function meteor_miners:maths/calculate/sin_and_cos
scoreboard players operation *TempSin1 Calc = *Output1 MathsIO
scoreboard players operation *TempCos1 Calc = *Output2 MathsIO
execute store result score *Input1 MathsIO run data get entity @s Rotation[1] 1000
function meteor_miners:maths/calculate/sin_and_cos
scoreboard players operation *TempSin2 Calc = *Output1 MathsIO
scoreboard players operation *TempCos2 Calc = *Output2 MathsIO
scoreboard players operation *Temp CubeId = @s CubeId