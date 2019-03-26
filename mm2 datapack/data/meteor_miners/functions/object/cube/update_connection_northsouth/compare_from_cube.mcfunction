tag @s add updatingcore
execute if entity @s[tag=core] run tag @s remove core
execute if score @s CubeCoreZ = *Temp CubeCoreZ run function meteor_miners:object/cube/update_connection_northsouth/from_cube