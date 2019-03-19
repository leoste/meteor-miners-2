tag @s remove connecting
tag @s remove connected

execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=connecting] if score @e[limit=1,sort=nearest] CubeEastId = @s CubeId run function meteor_miners:game/object/cube/connect/side_east
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=connecting] if score @e[limit=1,sort=nearest] CubeWestId = @s CubeId run function meteor_miners:game/object/cube/connect/side_west
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=connecting] if score @e[limit=1,sort=nearest] CubeNorthId = @s CubeId run function meteor_miners:game/object/cube/connect/side_north
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=connecting] if score @e[limit=1,sort=nearest] CubeSouthId = @s CubeId run function meteor_miners:game/object/cube/connect/side_south
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=connecting] if score @e[limit=1,sort=nearest] CubeUpId = @s CubeId run function meteor_miners:game/object/cube/connect/side_up
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=connecting] if score @e[limit=1,sort=nearest] CubeDownId = @s CubeId run function meteor_miners:game/object/cube/connect/side_down