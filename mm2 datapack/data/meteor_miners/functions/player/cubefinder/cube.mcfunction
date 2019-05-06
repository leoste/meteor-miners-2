#summon minecraft:area_effect_cloud ~0.5 ~ ~ {CustomName:"\"findtest\"",Tags:["east"],Age:-2147483648,Duration:-1,WaitTime:-2147483648}
#summon minecraft:area_effect_cloud ~-0.5 ~ ~ {CustomName:"\"findtest\"",Tags:["west"],Age:-2147483648,Duration:-1,WaitTime:-2147483648}
#summon minecraft:area_effect_cloud ~ ~0.5 ~ {CustomName:"\"findtest\"",Tags:["up"],Age:-2147483648,Duration:-1,WaitTime:-2147483648}
#summon minecraft:area_effect_cloud ~ ~-0.5 ~ {CustomName:"\"findtest\"",Tags:["down"],Age:-2147483648,Duration:-1,WaitTime:-2147483648}
#summon minecraft:area_effect_cloud ~ ~ ~0.5 {CustomName:"\"findtest\"",Tags:["south"],Age:-2147483648,Duration:-1,WaitTime:-2147483648}
#summon minecraft:area_effect_cloud ~ ~ ~-0.5 {CustomName:"\"findtest\"",Tags:["north"],Age:-2147483648,Duration:-1,WaitTime:-2147483648}
#execute at @s run kill @e[type=minecraft:area_effect_cloud,name=findtest,limit=5,sort=nearest]
#execute as @e[type=minecraft:area_effect_cloud,name=findtest] run function meteor_miners:player/cubefinder/found

scoreboard players operation *Temp FindCubeId = @s CubeId
execute at @s run particle minecraft:angry_villager ^ ^ ^ 0.2 0.2 0.2 0.01 1