execute positioned ~ ~ ~ run tp @s ~ ~ ~
execute store result score *TempRayX Find run data get entity @s Pos[0] 1000
execute store result score *TempRayY Find run data get entity @s Pos[1] 1000
execute store result score *TempRayZ Find run data get entity @s Pos[2] 1000
tp @s 0 0 0