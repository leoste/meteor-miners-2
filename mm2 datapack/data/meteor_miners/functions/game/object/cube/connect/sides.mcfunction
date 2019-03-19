tag @s remove connecting
scoreboard players operation *Temp CubeEastId = @s CubeEastId
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=connecting] if score *Temp CubeEastId = @s CubeId run function meteor_miners:game/object/cube/connect/side_east
scoreboard players operation *Temp CubeWestId = @s CubeWestId
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=connecting] if score *Temp CubeWestId = @s CubeId run function meteor_miners:game/object/cube/connect/side_west
scoreboard players operation *Temp CubeNorthId = @s CubeNorthId
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=connecting] if score *Temp CubeNorthId = @s CubeId run function meteor_miners:game/object/cube/connect/side_north
scoreboard players operation *Temp CubeSouthId = @s CubeSouthId
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=connecting] if score *Temp CubeSouthId = @s CubeId run function meteor_miners:game/object/cube/connect/side_south
scoreboard players operation *Temp CubeUpId = @s CubeUpId
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=connecting] if score *Temp CubeUpId = @s CubeId run function meteor_miners:game/object/cube/connect/side_up
scoreboard players operation *Temp CubeDownId = @s CubeDownId
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=connecting] if score *Temp CubeDownId = @s CubeId run function meteor_miners:game/object/cube/connect/side_down