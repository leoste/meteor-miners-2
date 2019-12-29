particle minecraft:dust 0.95 0.65 0 1 ~ ~ ~ 0.05 0.05 0.05 1 1 normal
execute if score *Temp2 Calc matches 0 run particle minecraft:flame ~ ~ ~ 0.02 0.02 0.02 0.015 1 force
execute if score *Temp1 Calc matches 1 run particle minecraft:cloud ~ ~ ~ 0.1 0.1 0.1 0.05 1 normal

scoreboard players add *Temp2 Calc 1
execute if score *Temp2 Calc matches 3 run scoreboard players set *Temp2 Calc 0

scoreboard players remove *Temp1 Calc 1
execute if score *Temp1 Calc matches 0.. positioned ^ ^ ^0.1 run function meteor_miners:decorations/rocket/misc/tiny_row_recurse