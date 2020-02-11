scoreboard players set *Info CubeStrForce 0
scoreboard players set *Info CubeAngForce 0
scoreboard players set *Info CubeVerForce 0
scoreboard players set *Info SeatInputRotY 0
scoreboard players set *Info SeatInputRotX 0
scoreboard players set *Info SeatInputFire 0
# contact the seat to get controls and do stuff with them
execute unless score @s SeatId matches -1 run function meteor_miners:object/cube/update_structure/contact_seat

# calculate movement changes etc
function meteor_miners:object/cube/update_momentum/core

scoreboard players operation *Temp CubeId = @s CubeId
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=!structured] if score @s CubeCoreId = *Temp CubeId run tag @s add structuring
execute at @s run function meteor_miners:object/cube/update_structure/cube