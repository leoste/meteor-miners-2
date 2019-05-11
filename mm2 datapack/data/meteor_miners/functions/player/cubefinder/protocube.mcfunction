execute unless score @s CubeId = *Temp CubeId run function meteor_miners:player/cubefinder/protocube_data

execute as @e[x=0,y=0,z=0,dx=0,dy=0,dz=0,type=minecraft:area_effect_cloud,name=ozero,limit=1] run function meteor_miners:player/cubefinder/ray
scoreboard players operation *TempRayX Find -= *TempCubeX Find
scoreboard players operation *TempRayY Find -= *TempCubeY Find
scoreboard players operation *TempRayZ Find -= *TempCubeZ Find

# transform from y to grid according to angle

scoreboard players set *Temp Calc 0
scoreboard players operation *Temp Calc -= *TempRayX Find
scoreboard players operation *Temp Calc *= *TempCos1 Calc
scoreboard players operation *TempX Calc = *TempRayZ Find
scoreboard players operation *TempX Calc *= *TempSin1 Calc
scoreboard players operation *TempX Calc -= *Temp Calc
scoreboard players operation *TempX Calc /= *1000 Constant

scoreboard players operation *TempY Calc = *TempRayY Find

scoreboard players operation *TempZ Calc = *TempRayZ Find
scoreboard players operation *TempZ Calc *= *TempCos1 Calc
scoreboard players operation *Temp Calc = *TempRayX Find
scoreboard players operation *Temp Calc *= *TempSin1 Calc
scoreboard players operation *TempZ Calc -= *Temp Calc
scoreboard players operation *TempZ Calc /= *1000 Constant

# transform from x to grid according to angle

scoreboard players operation *TempX Find = *TempX Calc

scoreboard players operation *TempZ Find = *TempZ Calc
scoreboard players operation *TempZ Find *= *TempCos2 Calc
scoreboard players operation *Temp Calc = *TempY Calc
scoreboard players operation *Temp Calc *= *TempSin2 Calc
scoreboard players operation *TempZ Find -= *Temp Calc
scoreboard players operation *TempZ Find /= *1000 Constant

scoreboard players set *Temp Calc 0
scoreboard players operation *Temp Calc -= *TempY Calc
scoreboard players operation *Temp Calc *= *TempCos2 Calc
scoreboard players operation *TempY Find = *TempZ Calc
scoreboard players operation *TempY Find *= *TempSin2 Calc
scoreboard players operation *TempY Find -= *Temp Calc
scoreboard players operation *TempY Find /= *1000 Constant

execute if score *TempX Find matches -500..500 if score *TempY Find matches -500..500 if score *TempZ Find matches -500..500 run function meteor_miners:player/cubefinder/cube