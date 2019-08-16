execute store result entity @s Rotation[0] float 0.001 run scoreboard players get *Input1 MathsIO
execute positioned as @s rotated as @s run tp @s 0.0 0.0 0.0 ~-90 0
execute positioned as @s rotated as @s run tp @s ^ ^ ^100
execute store result score *Output1 MathsIO run data get entity @s Pos[2] 10000
execute store result score *Output2 MathsIO run data get entity @s Pos[0] 10000
execute positioned as @s run tp @s 0 0 0