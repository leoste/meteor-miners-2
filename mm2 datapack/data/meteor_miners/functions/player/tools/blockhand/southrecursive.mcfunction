execute at @s run tp @s ^ ^ ^-1
scoreboard players remove *Temp Calc 1
execute if score *Temp Calc matches 0.. run function meteor_miners:player/tools/blockhand/southrecursive