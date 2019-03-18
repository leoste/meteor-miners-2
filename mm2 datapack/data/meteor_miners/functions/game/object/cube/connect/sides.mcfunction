tag @s remove connecting
tag @s remove connected

execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=connecting] if score @e[limit=1,sort=nearest] CubeEastId = @s CubeId run tag @s add connected
execute run tp @e[type=minecraft:area_effect_cloud,name=cube,tag=connected] ^1 ^ ^ ~ ~
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=connected] at @s run function meteor_miners:game/object/cube/connect/cube

execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=connecting] if score @e[limit=1,sort=nearest] CubeWestId = @s CubeId run tag @s add connected
execute run tp @e[type=minecraft:area_effect_cloud,name=cube,tag=connected] ^-1 ^ ^ ~ ~
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=connected] at @s run function meteor_miners:game/object/cube/connect/cube

execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=connecting] if score @e[limit=1,sort=nearest] CubeSouthId = @s CubeId run tag @s add connected
execute run tp @e[type=minecraft:area_effect_cloud,name=cube,tag=connected] ^ ^ ^1 ~ ~
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=connected] at @s run function meteor_miners:game/object/cube/connect/cube

execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=connecting] if score @e[limit=1,sort=nearest] CubeNorthId = @s CubeId run tag @s add connected
execute run tp @e[type=minecraft:area_effect_cloud,name=cube,tag=connected] ^ ^ ^-1 ~ ~
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=connected] at @s run function meteor_miners:game/object/cube/connect/cube

execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=connecting] if score @e[limit=1,sort=nearest] CubeUpId = @s CubeId run tag @s add connected
execute run tp @e[type=minecraft:area_effect_cloud,name=cube,tag=connected] ^ ^1 ^ ~ ~
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=connected] at @s run function meteor_miners:game/object/cube/connect/cube

execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=connecting] if score @e[limit=1,sort=nearest] CubeDownId = @s CubeId run tag @s add connected
execute run tp @e[type=minecraft:area_effect_cloud,name=cube,tag=connected] ^ ^-1 ^ ~ ~
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=connected] at @s run function meteor_miners:game/object/cube/connect/cube