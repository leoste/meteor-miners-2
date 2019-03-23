tag @s remove updatingblock
execute if entity @s[scores={BlockType=0}] run function meteor_miners:object/block/update_structure/medium
data merge entity @s {Pose:{Head:[-0.1f,0f,0f]}}
execute as @s store result entity @s Pose.Head[0] float 1 run data get entity @s Rotation[1] 1