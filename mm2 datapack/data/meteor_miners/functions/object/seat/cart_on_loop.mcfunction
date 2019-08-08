scoreboard players set *Temp Calc 0

#capture player raw inputs
tag @s add onloopcart
execute at @s as @a[tag=ingame,limit=1,distance=..1,nbt={RootVehicle:{Entity:{Passengers:[{Tags:["onloopcart"]}]}}}] run function meteor_miners:object/seat/mocap/player
tag @s remove onloopcart

#interpret player inputs
execute if score *Temp Calc matches 0 run function meteor_miners:object/seat/mocap/norider
execute if score *Temp Calc matches 1 run function meteor_miners:object/seat/mocap/interpret