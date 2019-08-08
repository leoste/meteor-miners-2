execute store result score @s SeatMocapX run data get entity @s Motion[0] 1000
execute store result score @s SeatMocapZ run data get entity @s Motion[2] 1000
execute store result score @s SeatInputRotX run data get entity @s Rotation[0] 1000
execute store result score @s SeatInputRotY run data get entity @s Rotation[1] 1000

scoreboard players operation *Input1 MathsIO = @s SeatInputRotX
function meteor_miners:maths/calculate/sin_and_cos

# get the W-S component. 10k..18k: W, -10k..-18k: S. 0-2k: meaningless interference from AD.
scoreboard players operation *Temp Calc = @s SeatMocapX
scoreboard players operation *Temp Calc *= *Output1 MathsIO
scoreboard players operation *TempWS Calc = @s SeatMocapZ
scoreboard players operation *TempWS Calc *= *Output2 MathsIO
scoreboard players operation *TempWS Calc -= *Temp Calc

# get the A-D component. 10k..18k: A, -10k..-18k: D. 0-2k: meaningless interference from WS.
scoreboard players operation *TempAD Calc = @s SeatMocapX
scoreboard players operation *TempAD Calc *= *Output2 MathsIO
scoreboard players operation *Temp Calc = @s SeatMocapZ
scoreboard players operation *Temp Calc *= *Output1 MathsIO
scoreboard players operation *TempAD Calc += *Temp Calc