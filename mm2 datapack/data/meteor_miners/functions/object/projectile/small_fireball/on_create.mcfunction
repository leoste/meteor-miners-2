# parameters
scoreboard players set @s ProjectileDamage 5
scoreboard players set @s ProjectileMaxAge 100

scoreboard players set @s ProjectileCurAge 0

# movement maths

execute store result entity @s Rotation[0] float 0.001 run scoreboard players get *Fire0 Calc
execute store result entity @s Rotation[1] float 0.001 run scoreboard players get *Fire1 Calc

execute at @s rotated as @s run tp @s ^ ^ ^1

execute store result score *Temp0 Calc run data get entity @s Pos[0] 1000
execute store result score *Temp1 Calc run data get entity @s Pos[1] 1000
execute store result score *Temp2 Calc run data get entity @s Pos[2] 1000

execute store result entity @s direction[0] double 0.0001 run scoreboard players get *Temp0 Calc
execute store result entity @s power[0] double 0.0001 run scoreboard players get *Temp0 Calc
execute store result entity @s direction[1] double 0.0001 run scoreboard players get *Temp1 Calc
execute store result entity @s power[1] double 0.0001 run scoreboard players get *Temp1 Calc
execute store result entity @s direction[2] double 0.0001 run scoreboard players get *Temp2 Calc
execute store result entity @s power[2] double 0.0001 run scoreboard players get *Temp2 Calc

execute rotated as @s run tp @s ~ ~ ~ ~ ~

tag @s remove create_fireball