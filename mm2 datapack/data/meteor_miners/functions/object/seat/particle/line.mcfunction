particle minecraft:dust 0.5 0.5 0.5 1 ~ ~ ~ 0 0 0 0.1 1 force @s
scoreboard players remove *TempParticle Calc 1
execute if score *TempParticle Calc matches 1.. positioned ^ ^ ^0.5 run function meteor_miners:object/seat/particle/line