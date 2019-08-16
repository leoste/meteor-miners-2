# straight speed

scoreboard players set *Temp1 Calc 1000

# calculate universe restriction to gaining new speed
scoreboard players operation *Temp2 Calc = @s CubeStrSpeed

# this block isn't necessary anymore since assuming C to be 1 b/t or 20 b/s
# this is necessary cause 0.5 is floored to 0 and -0.5 is floored to -1 but i need 0.5 to also become 1. this fixes causes a bit of stuttering sometimes but meh
#execute if score *Temp2 Calc matches 0.. run scoreboard players operation *Temp2 Calc += *universeC-1 Constant
#scoreboard players operation *Temp2 Calc /= *universeC Constant

execute if score @s CubeStrSpeed matches 0.. run scoreboard players operation *Temp1 Calc -= *Temp2 Calc
execute unless score @s CubeStrSpeed matches 0.. run scoreboard players operation *Temp1 Calc += *Temp2 Calc

# calculate restriction with the force that should be added
scoreboard players operation *Temp1 Calc *= @s CubeStrForce

# combine with universe drag
scoreboard players operation *Temp3 Calc = *universeDrag Constant
scoreboard players operation *Temp3 Calc *= *Temp2 Calc
scoreboard players operation *Temp1 Calc -= *Temp3 Calc

# very basic calculation to take inertia into account, sort of, basically more weight = less speed gain
execute if score @s CubeTotalWeight matches 1.. run scoreboard players operation *Temp1 Calc /= @s CubeTotalWeight

# add speed gain and universe drag to current speed
scoreboard players operation *Temp1 Calc /= *1000 Constant
scoreboard players operation @s CubeStrSpeed += *Temp1 Calc


# angular speed

scoreboard players set *Temp1 Calc 1000

# calculate universe restriction to gaining new speed

# radius in 1/1000
scoreboard players operation *Temp2 Calc = @s CubeCoreMaxR
scoreboard players operation *Temp2 Calc *= *1000 Constant
scoreboard players add *Temp2 Calc 500

# times angular speed in degrees/tick
scoreboard players operation *Temp2 Calc *= @s CubeAngSpeed

scoreboard players operation *Temp2 Calc /= *360/2PI Constant

# this block isn't necessary anymore since assuming C to be 1 b/t or 20 b/s
# divide by universe speed limit
#execute if score *Temp2 Calc matches 0.. run scoreboard players operation *Temp2 Calc += *universeC-1 Constant
#scoreboard players operation *Temp2 Calc /= *universeC Constant

execute if score @s CubeAngSpeed matches 0.. run scoreboard players operation *Temp1 Calc -= *Temp2 Calc
execute unless score @s CubeAngSpeed matches 0.. run scoreboard players operation *Temp1 Calc += *Temp2 Calc

# calculate restriction with the force that should be added
scoreboard players operation *Temp1 Calc *= @s CubeAngForce

# combine with universe drag
scoreboard players operation *Temp3 Calc = *universeDrag Constant
scoreboard players operation *Temp3 Calc *= *Temp2 Calc
scoreboard players operation *Temp1 Calc -= *Temp3 Calc

# very basic calculation to take inertia into account, sort of, basically more weight = less speed gain
execute if score @s CubeTotalWeight matches 1.. run scoreboard players operation *Temp1 Calc /= @s CubeTotalWeight

# add speed gain and universe drag to current speed
scoreboard players operation *Temp1 Calc *= *1000 Constant
scoreboard players operation *Temp1 Calc /= *2PI/360m Constant
scoreboard players operation @s CubeAngSpeed += *Temp1 Calc


# teleport
# if there is no rotation then skip calculating radiuses etc because otherwise we would get a divide by zero
execute if score @s CubeAngSpeed matches 0 run function meteor_miners:object/cube/update_momentum/calc_point_zero
# for more than 30 degrees we dont need fractions that much
execute if score @s CubeAngSpeed matches ..-30001 run function meteor_miners:object/cube/update_momentum/calc_point_normal
execute if score @s CubeAngSpeed matches 30001.. run function meteor_miners:object/cube/update_momentum/calc_point_normal
# for less than 30 degrees sin values start being not too accurate so we use a more accurate sine calculation
execute if score @s CubeAngSpeed matches -30000..-5001 run function meteor_miners:object/cube/update_momentum/calc_point_accurate
execute if score @s CubeAngSpeed matches 5001..30000 run function meteor_miners:object/cube/update_momentum/calc_point_accurate
# for less than 5 degrees our calculations get very inaccurate, because of this we approximate it
execute if score @s CubeAngSpeed matches -5000..5000 run function meteor_miners:object/cube/update_momentum/calc_point_tiny