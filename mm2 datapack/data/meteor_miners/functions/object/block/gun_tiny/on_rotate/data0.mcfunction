function meteor_miners:object/block/rotate_arm_left
execute as @e[type=minecraft:area_effect_cloud,tag=cube,tag=core] run execute if score @s BlockId = *TempRotater BlockId run function meteor_miners:object/cube/rotate/y180/core
scoreboard players add @s BlockData 1