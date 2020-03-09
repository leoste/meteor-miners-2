summon minecraft:armor_stand ~ ~ ~ {CustomName:"\"create_seat\"",Tags:["marked"],Passengers:[{id:"minecraft:minecart",CustomName:"\"create_seat\"",Tags:["marked"],Invulnerable:1}],NoGravity:1,Marker:1,Invisible:1,Invulnerable:1}
execute as @e[type=minecraft:armor_stand,name=create_seat] run function meteor_miners:object/seat/create/aec_init_values
execute as @e[type=minecraft:minecart,name=create_seat] run function meteor_miners:object/seat/create/cart_init_values
function meteor_miners:object/seat/create/last_init_values