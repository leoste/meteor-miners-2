# add last check to see if cubes still exist and are able to be connected, they mightve been connected in the meantime
scoreboard players operation @s ConCubeToId = *Temp FindCubeId
scoreboard players operation *Temp ConCubeFromId = @s ConCubeFromId
scoreboard players operation *Temp ConCubeToId = @s ConCubeToId
execute as @e[type=minecraft:area_effect_cloud,name=cube] run function meteor_miners:player/connector/on_click/cube_prepare
execute if score @s ConDirection matches 1 run function meteor_miners:object/cube/connect/run/eastwest
execute if score @s ConDirection matches 0 run function meteor_miners:object/cube/connect/run/westeast
execute if score @s ConDirection matches 3 run function meteor_miners:object/cube/connect/run/downup
execute if score @s ConDirection matches 2 run function meteor_miners:object/cube/connect/run/updown
execute if score @s ConDirection matches 5 run function meteor_miners:object/cube/connect/run/southnorth
execute if score @s ConDirection matches 4 run function meteor_miners:object/cube/connect/run/northsouth
scoreboard players set @s ConState 0