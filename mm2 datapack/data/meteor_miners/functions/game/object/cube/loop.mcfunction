# do generic stuff here
execute run function meteor_miners:game/object/cube/loop/update_structure

# do instance-specific functions in on_loop
execute as @e[type=minecraft:area_effect_cloud,name=cube] at @s run function meteor_miners:game/object/cube/on_loop