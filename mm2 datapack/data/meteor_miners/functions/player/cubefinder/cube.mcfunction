summon minecraft:area_effect_cloud ~ ~ ~ {CustomName:"\"finder\"",Age:-2147483648,Duration:-1,WaitTime:-2147483648}
execute as @e[type=minecraft:area_effect_cloud,name=finder] at @s run function meteor_miners:player/cubefinder/finder
execute store result score *Temp FindX run data get entity @s Pos[0] 16
execute store result score *Temp FindY run data get entity @s Pos[1] 16
execute store result score *Temp FindZ run data get entity @s Pos[2] 16
scoreboard players operation *TempX FindDistance -= *TempX2 FindDistance
scoreboard players operation *TempY FindDistance -= *TempY2 FindDistance
scoreboard players operation *TempZ FindDistance -= *TempZ2 FindDistance
scoreboard players operation *Temp FindCubeId = @s CubeId