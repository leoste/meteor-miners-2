tag @s remove updatingblock

#attempt to fix blocks lagging behind
execute store result score *Temp1 PosX run data get entity @s Pos[0] 1000
execute store result score *Temp1 PosY run data get entity @s Pos[1] 1000
execute store result score *Temp1 PosZ run data get entity @s Pos[2] 1000
#subtract old diff
scoreboard players operation *Temp1 PosX += @s PosX
scoreboard players operation *Temp1 PosY += @s PosY
scoreboard players operation *Temp1 PosZ += @s PosZ

execute if entity @s[scores={BlockType=2}] run function meteor_miners:object/block/slope/on_update_structure/run
execute if entity @s[scores={BlockType=3}] run function meteor_miners:object/block/medium/on_update_structure/run
execute if entity @s[scores={BlockType=4}] run function meteor_miners:object/block/corner/on_update_structure/run

#attempt to fix blocks lagging behind
execute store result score *Temp2 PosX run data get entity @s Pos[0] 1000
execute store result score *Temp2 PosY run data get entity @s Pos[1] 1000
execute store result score *Temp2 PosZ run data get entity @s Pos[2] 1000
#get diff
scoreboard players operation *Temp1 PosX -= *Temp2 PosX
scoreboard players operation *Temp1 PosY -= *Temp2 PosY
scoreboard players operation *Temp1 PosZ -= *Temp2 PosZ
#multiply by two
scoreboard players operation *Temp1 PosX *= *2 Constant
scoreboard players operation *Temp1 PosZ *= *2 Constant
scoreboard players operation *Temp1 PosY *= *2 Constant
#store diff in itself for later
scoreboard players operation @s PosX = *Temp1 PosX
scoreboard players operation @s PosY = *Temp1 PosY
scoreboard players operation @s PosZ = *Temp1 PosZ
#add diff for seemingly two times teleport
scoreboard players operation *Temp2 PosX -= *Temp1 PosX
scoreboard players operation *Temp2 PosY -= *Temp1 PosY
scoreboard players operation *Temp2 PosZ -= *Temp1 PosZ

execute store result entity @s Pos[0] double 0.001 run scoreboard players get *Temp2 PosX
execute store result entity @s Pos[1] double 0.001 run scoreboard players get *Temp2 PosY
execute store result entity @s Pos[2] double 0.001 run scoreboard players get *Temp2 PosZ

data merge entity @s {Pose:{Head:[-0.1f,0f,0f]},Fire:300s}
execute as @s store result entity @s Pose.Head[0] float 1 run data get entity @s Rotation[1] 1

#these commands might have an impact on performance, needs to be tested
scoreboard players operation *Temp BlockType = @s BlockType
scoreboard players operation *Temp BlockType *= *16 Constant
scoreboard players operation *Temp BlockType += @s BlockData
execute as @s store result entity @s ArmorItems[3].tag.Damage int 1 run scoreboard players get *Temp BlockType