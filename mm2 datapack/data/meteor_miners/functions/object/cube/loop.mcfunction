tag @e[type=minecraft:armor_stand,name=block] add updatingblock

# do generic stuff here
execute run function meteor_miners:object/cube/update_structure/run

# do instance-specific functions in on_loop
execute as @e[type=minecraft:area_effect_cloud,name=cube] at @s run function meteor_miners:object/cube/on_loop