# 6 blocks or 384 1/64-nths
scoreboard players set *Temp FindDistance 384
scoreboard players set *Temp FindCubeId -1
scoreboard players set *Temp FindCubeSide -1
scoreboard players set *Temp CubeId -1
summon minecraft:area_effect_cloud 0 0 0 {CustomName:"\"findray\"",Age:-2147483648,Duration:-1,WaitTime:-2147483648}
execute at @s anchored eyes rotated as @s run function meteor_miners:player/cubefinder/recurse
kill @e[type=minecraft:area_effect_cloud,name=findray,limit=1,x=0,y=0,z=0,dx=0,dy=0,dz=0]
# execute as @e[type=minecraft:area_effect_cloud,name=cube] if score @s CubeId = *Temp FindCubeId at @s run particle minecraft:campfire_cosy_smoke ^ ^ ^ 0 0 0 0.1 20