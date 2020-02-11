execute store result score *Temp SeatMocapX run data get entity @s Motion[0] 1000
execute store result score *Temp SeatMocapZ run data get entity @s Motion[2] 1000
execute store result score *Temp SeatInputRotX run data get entity @s Rotation[0] 1000
execute store result score *Temp SeatInputRotY run data get entity @s Rotation[1] 1000
scoreboard players operation *Temp SeatInputFire = @s SeatInputFire
scoreboard players set *Temp Calc 1