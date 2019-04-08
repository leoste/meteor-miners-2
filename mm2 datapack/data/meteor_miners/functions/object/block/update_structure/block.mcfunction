tag @s remove updatingblock

execute if entity @s[scores={BlockType=2}] run function meteor_miners:object/block/slope/on_update_structure/run
execute if entity @s[scores={BlockType=3}] run function meteor_miners:object/block/medium/on_update_structure/run
execute if entity @s[scores={BlockType=4}] run function meteor_miners:object/block/corner/on_update_structure/run

data merge entity @s {Pose:{Head:[-0.1f,0f,0f]},Fire:300s}
execute as @s store result entity @s Pose.Head[0] float 1 run data get entity @s Rotation[1] 1

#these commands might have an impact on performance, needs to be tested
scoreboard players operation *Temp BlockType = @s BlockType
scoreboard players operation *Temp BlockType *= *16 Constant
scoreboard players operation *Temp BlockType += @s BlockData
execute as @s store result entity @s ArmorItems[3].tag.Damage int 1 run scoreboard players get *Temp BlockType