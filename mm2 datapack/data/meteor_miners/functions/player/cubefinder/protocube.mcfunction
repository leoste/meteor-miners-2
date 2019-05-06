execute unless score @s CubeId = *Temp CubeId run function meteor_miners:player/cubefinder/protocube_data

execute as @e[type=minecraft:area_effect_cloud,name=findray,limit=1,x=0,y=0,z=0,dx=0,dy=0,dz=0] run function meteor_miners:player/cubefinder/ray
scoreboard players operation *TempRayX Find -= *TempCubeX Find
scoreboard players operation *TempRayY Find -= *TempCubeY Find
scoreboard players operation *TempRayZ Find -= *TempCubeZ Find

# transform from y to grid according to angle

scoreboard players operation *TempX Calc = *TempRayX Find
#scoreboard players operation *TempX Calc *= *TempCos1 Calc
#scoreboard players operation *TempX Calc /= *1000 Constant
#scoreboard players operation *Temp Calc = *TempRayZ Find
#scoreboard players operation *Temp Calc *= *TempSin1 Calc
#scoreboard players operation *Temp Calc /= *1000 Constant
#scoreboard players operation TempX Calc -= *Temp Calc
scoreboard players operation *TempY Calc = *TempRayY Find
scoreboard players operation *TempZ Calc = *TempRayZ Find
#scoreboard players operation *TempZ Calc *= *TempCos1 Calc
#scoreboard players operation *TempZ Calc /= *1000 Constant
#scoreboard players operation *Temp Calc = *TempRayX Find
#scoreboard players operation *Temp Calc *= *TempSin1 Calc
#scoreboard players operation *Temp Calc /= *1000 Constant
#scoreboard players operation TempZ Calc -= *Temp Calc

# transform from z to grid according to angle

scoreboard players operation *TempCastX Find = *TempX Calc
#scoreboard players operation *TempCastX Find *= *TempCos2 Calc
#scoreboard players operation *TempCastX Find /= *1000 Constant
#scoreboard players operation *Temp Calc = *TempY Calc
#scoreboard players operation *Temp Calc *= *TempSin1 Calc
#scoreboard players operation *Temp Calc /= *1000 Constant
#scoreboard players operation *TempCastX Find -= *Temp Calc
scoreboard players operation *TempCastY Find = *TempY Calc
#scoreboard players operation *TempCastY Find *= *TempCos Calc
#scoreboard players operation *TempCastY Find /= *1000 Constant
#scoreboard players operation *Temp Calc = *TempX Calc
#scoreboard players operation *Temp Calc *= *TempSin1 Calc
#scoreboard players operation *Temp Calc /= *1000 Constant
#scoreboard players operation *TempCastY Find -= *Temp Calc
scoreboard players operation *TempCastZ Find = *TempZ Calc

scoreboard players operation *TempX Find = *TempCastX Find
scoreboard players operation *TempY Find = *TempCastY Find
scoreboard players operation *TempZ Find = *TempCastZ Find
scoreboard players operation *TempCastX Find += *TempCubeX Find
scoreboard players operation *TempCastY Find += *TempCubeY Find
scoreboard players operation *TempCastZ Find += *TempCubeZ Find

scoreboard players operation *TempX1 Calc = *TempCubeX Find
scoreboard players operation *TempY1 Calc = *TempCubeY Find
scoreboard players operation *TempZ1 Calc = *TempCubeZ Find
scoreboard players remove *TempX1 Calc 500
scoreboard players remove *TempY1 Calc 500
scoreboard players remove *TempZ1 Calc 500
scoreboard players operation *TempX2 Calc = *TempCubeX Find
scoreboard players operation *TempY2 Calc = *TempCubeY Find
scoreboard players operation *TempZ2 Calc = *TempCubeZ Find
scoreboard players add *TempX2 Calc 500
scoreboard players add *TempY2 Calc 500
scoreboard players add *TempZ2 Calc 500

execute if score *TempCastX Find >= *TempX1 Calc if score *TempCastX Find <= *TempX2 Calc if score *TempCastY Find >= *TempY1 Calc if score *TempCastY Find <= *TempY2 Calc if score *TempCastZ Find >= *TempZ1 Calc if score *TempCastZ Find <= *TempZ2 Calc run function meteor_miners:player/cubefinder/cube