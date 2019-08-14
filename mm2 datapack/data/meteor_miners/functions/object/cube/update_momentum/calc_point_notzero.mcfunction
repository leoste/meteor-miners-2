# calculate radius of curve
scoreboard players operation *Temp1 Calc = @s CubeStrSpeed
scoreboard players operation *Temp1 Calc *= *360/2PI Constant
scoreboard players operation *Temp1 Calc /= @s CubeAngSpeed

# calculate sin and cos
scoreboard players operation *Input1 MathsIO = @s CubeAngSpeed
function meteor_miners:maths/calculate/sin_and_cos

# calculate x and y. if radius gets too big will have to step up our game to avoid integer overflow
execute unless score @s CubeAngSpeed matches -2000..2000 run function meteor_miners:object/cube/update_momentum/calc_normal_radius
execute if score @s CubeAngSpeed matches -2000..2000 run function meteor_miners:object/cube/update_momentum/calc_hugh_mungus

scoreboard players operation *Temp1 test = *Temp1 Calc
scoreboard players operation *TempX test = *TempX Calc
scoreboard players operation *TempY test = *TempY Calc