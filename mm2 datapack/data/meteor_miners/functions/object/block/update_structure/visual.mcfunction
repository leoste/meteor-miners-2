scoreboard players operation @s BlockDataOld = @s BlockData

# calculate and display
scoreboard players operation *Temp BlockType = @s BlockType
scoreboard players operation *Temp BlockType *= *4 Constant
scoreboard players operation *Temp BlockType += @s BlockData
execute as @s store result entity @s ArmorItems[3].tag.CustomModelData int 1 run scoreboard players get *Temp BlockType