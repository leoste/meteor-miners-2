scoreboard players operation *Temp1 BlockId = @s BlockId
scoreboard players operation @s BlockStyle = *Temp BlockStyle

scoreboard players add *TempCount Calc 1

execute as @e[type=minecraft:armor_stand,name=block] if score @s BlockId = *Temp1 BlockId run function meteor_miners:object/cube/update_coreid/tagged_block/block/block