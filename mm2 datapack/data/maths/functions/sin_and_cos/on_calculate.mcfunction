execute store result entity @s Rotation[0] float 0.001 run scoreboard players get *Input1 MathsIO
execute rotated as @s run tp @s ~ ~ ~ ~-90 0
execute rotated as @s run tp @s ^ ^ ^1
execute store result score *Output1 MathsIO run data get entity @s Pos[2] 1000
execute store result score *Output2 MathsIO run data get entity @s Pos[0] 1000
kill @s