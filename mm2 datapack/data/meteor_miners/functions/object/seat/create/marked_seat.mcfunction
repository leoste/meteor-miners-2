summon minecraft:area_effect_cloud ~ ~ ~ {CustomName:"\"create_seat\"",Tags:["marked"],Age:-2147483648,Duration:-1,WaitTime:-2147483648,Passengers:[{id:"minecraft:minecart",CustomName:"\"create_seat\"",Tags:["marked"],NoGravity:1}]}
execute as @e[type=minecraft:area_effect_cloud,name=create_seat] run function meteor_miners:object/seat/create/aec_init_values
execute as @e[type=minecraft:minecart,name=create_seat] run function meteor_miners:object/seat/create/cart_init_values
function meteor_miners:object/seat/create/last_init_values