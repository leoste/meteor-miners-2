scoreboard players operation @s BlockDataOld = @s BlockData

# calculate and display
scoreboard players operation *Temp BlockType = @s BlockType
scoreboard players operation *Temp BlockType *= *16 Constant
scoreboard players operation *Temp BlockData = @s BlockData
scoreboard players operation *Temp BlockData *= *4 Constant
scoreboard players operation *Temp BlockType += *Temp BlockData
scoreboard players operation *Temp BlockType += @s BlockStyle
execute as @s store result entity @s ArmorItems[3].tag.CustomModelData int 1 run scoreboard players get *Temp BlockType
execute if entity @s[tag=armed] as @s store result entity @s HandItems[0].tag.CustomModelData int 1 run scoreboard players get *Temp BlockType