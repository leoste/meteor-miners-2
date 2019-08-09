# calculate universe restriction to gaining new speed
scoreboard players set *Temp1 Calc 1000
scoreboard players operation *Temp2 Calc = @s CubeStrSpeed
# this is necessary cause 0.5 is floored to 0 and -0.5 is floored to -1 but i need 0.5 to also become 1. this fixes causes a bit of stuttering sometimes but meh
execute if score *Temp2 Calc matches 0.. run scoreboard players operation *Temp2 Calc += *universeC-1 Constant
scoreboard players operation *Temp2 Calc /= *universeC Constant
execute if score @s CubeStrSpeed matches 0.. run scoreboard players operation *Temp1 Calc -= *Temp2 Calc
execute unless score @s CubeStrSpeed matches 0.. run scoreboard players operation *Temp1 Calc += *Temp2 Calc

scoreboard players operation SPEEDLIMIT CubeStrSpeed = *Temp1 Calc

# calculate restriction with the force that should be added
scoreboard players operation *Temp1 Calc *= @s CubeStrForce

# combine with universe drag
scoreboard players operation *Temp3 Calc = *universeDrag Constant
scoreboard players operation *Temp3 Calc *= *Temp2 Calc
scoreboard players operation *Temp1 Calc -= *Temp3 Calc

# calculate how much speed this force will add based on total weight (not implemented yet)
#scoreboard players operation *Temp1 Calc /= @s CubeTotalWeight

# add speed gain and universe drag to current speed
scoreboard players operation *Temp1 Calc /= *1000 Constant
scoreboard players operation @s CubeStrSpeed += *Temp1 Calc

execute if score @s CubeStrSpeed > *universeDrag Constant run scoreboard players operation @s CubeStrSpeed -= *universeDrag
execute if score @s CubeStrSpeed < *universeDrag Constant run scoreboard players operation @s CubeStrSpeed += *universeDrag