tag @s remove updatingblock

execute if entity @s[scores={BlockType=1}] run function meteor_miners:object/block/tiny/on_update_structure/run
execute if entity @s[scores={BlockType=2}] run function meteor_miners:object/block/medium/on_update_structure/run
execute if entity @s[scores={BlockType=3}] run function meteor_miners:object/block/slope/on_update_structure/run
execute if entity @s[scores={BlockType=6}] run function meteor_miners:object/block/corner/on_update_structure/run
execute if entity @s[scores={BlockType=8}] run function meteor_miners:object/block/core/on_update_structure/run
execute if entity @s[scores={BlockType=9}] run function meteor_miners:object/block/cabin/on_update_structure/run
execute if entity @s[scores={BlockType=10}] run function meteor_miners:object/block/emp/on_update_structure/run

data merge entity @s {Pose:{Head:[-0.1f,0f,0f]}}
execute as @s store result entity @s Pose.Head[0] float 1 run data get entity @s Rotation[1] 1

#these commands might have an impact on performance, needs to be tested
scoreboard players operation *Temp BlockType = @s BlockType
scoreboard players operation *Temp BlockType *= *4 Constant
scoreboard players operation *Temp BlockType += @s BlockData
execute as @s store result entity @s ArmorItems[3].tag.CustomModelData int 1 run scoreboard players get *Temp BlockType