summon minecraft:area_effect_cloud ~ ~ ~ {CustomName:"\"finder\"",Age:-2147483648,Duration:-1,WaitTime:-2147483648}
execute as @e[type=minecraft:area_effect_cloud,name=finder] at @s run function meteor_miners:player/cubefinder/finder
execute store result score *TempX FindDistance run data get entity @s Pos[0] 256
execute store result score *TempY FindDistance run data get entity @s Pos[1] 256
execute store result score *TempZ FindDistance run data get entity @s Pos[2] 256
scoreboard players operation *TempX FindDistance -= *TempX2 FindDistance
scoreboard players operation *TempY FindDistance -= *TempY2 FindDistance
scoreboard players operation *TempZ FindDistance -= *TempZ2 FindDistance
scoreboard players operation *Temp FindCubeId = @s CubeId