summon minecraft:armor_stand ~ ~ ~ {Tags:["create_seat","marked"],Passengers:[{id:"minecraft:minecart",Tags:["create_seat","marked"],Invulnerable:1}],NoGravity:1,Marker:1,Invisible:1,Invulnerable:1}
execute as @e[type=minecraft:armor_stand,tag=create_seat] run function meteor_miners:object/seat/create/aec_init_values
execute as @e[type=minecraft:minecart,tag=create_seat] run function meteor_miners:object/seat/create/cart_init_values
function meteor_miners:object/seat/create/last_init_values