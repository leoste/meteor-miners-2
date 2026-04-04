kill @e[type=minecraft:area_effect_cloud,tag=ozero]
summon minecraft:area_effect_cloud 0 0 0 {Tags:["ozero"],Age:-2147483648,Duration:-1,WaitTime:-2147483648}

# might throw error but is actually valid 1.14 command
schedule function meteor_miners:schedule_ozero 2147483647t