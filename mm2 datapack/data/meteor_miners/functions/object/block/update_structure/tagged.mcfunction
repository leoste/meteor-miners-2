tag @s remove updatingblock

execute if entity @s[scores={BlockType=1}] run function meteor_miners:object/block/tiny/on_update_structure/run
execute if entity @s[scores={BlockType=2}] run function meteor_miners:object/block/medium/on_update_structure/run
execute if entity @s[scores={BlockType=3}] run function meteor_miners:object/block/slope/on_update_structure/run
execute if entity @s[scores={BlockType=6}] run function meteor_miners:object/block/corner/on_update_structure/run
execute if entity @s[scores={BlockType=8}] run function meteor_miners:object/block/core/on_update_structure/run
execute if entity @s[scores={BlockType=9}] run function meteor_miners:object/block/cabin/on_update_structure/run
execute if entity @s[scores={BlockType=10}] run function meteor_miners:object/block/emp/on_update_structure/run
execute if entity @s[scores={BlockType=11}] run function meteor_miners:object/block/rocket_small/on_update_structure/run
execute if entity @s[scores={BlockType=12}] run function meteor_miners:object/block/rocket_tiny/on_update_structure/run
execute if entity @s[scores={BlockType=13}] run function meteor_miners:object/block/gun_tiny/on_update_structure/run

data modify entity @s Pose.Head set value [0.1f,0.0f,0.0f]
execute as @s store result entity @s Pose.Head[0] float 1 run data get entity @s Rotation[1] 1

execute unless score @s BlockData = @s BlockDataOld run function meteor_miners:object/block/update_structure/visual