scoreboard players operation @s SeatInputRotX = *Temp SeatInputRotX
scoreboard players operation @s SeatInputRotY = *Temp SeatInputRotY
scoreboard players operation @s SeatInputFire = *Temp SeatInputFire

scoreboard players operation *Input1 MathsIO = *Temp SeatInputRotX
function meteor_miners:maths/calculate/sin_and_cos

# get the W-S component. 10k..18k: W, -10k..-18k: S. 0-2k: meaningless interference from AD.
scoreboard players operation *Temp Calc = *Temp SeatMocapX
scoreboard players operation *Temp Calc *= *Output1 MathsIO
scoreboard players operation *TempWS Calc = *Temp SeatMocapZ
scoreboard players operation *TempWS Calc *= *Output2 MathsIO
scoreboard players operation *TempWS Calc -= *Temp Calc

# get the A-D component. 10k..18k: A, -10k..-18k: D. 0-2k: meaningless interference from WS.
scoreboard players operation *TempAD Calc = *Temp SeatMocapX
scoreboard players operation *TempAD Calc *= *Output2 MathsIO
scoreboard players operation *Temp Calc = *Temp SeatMocapZ
scoreboard players operation *Temp Calc *= *Output1 MathsIO
scoreboard players operation *TempAD Calc += *Temp Calc

execute if score *TempWS Calc matches -5999..5999 if score *TempAD Calc matches -5999..5999 run scoreboard players set @s SeatInputMove 0
execute if score *TempWS Calc matches 6000.. if score *TempAD Calc matches -5999..5999 run scoreboard players set @s SeatInputMove 1
execute if score *TempWS Calc matches 6000.. if score *TempAD Calc matches 6000.. run scoreboard players set @s SeatInputMove 2
execute if score *TempWS Calc matches -5999..5999 if score *TempAD Calc matches 6000.. run scoreboard players set @s SeatInputMove 3
execute if score *TempWS Calc matches ..-6000 if score *TempAD Calc matches 6000.. run scoreboard players set @s SeatInputMove 4
execute if score *TempWS Calc matches ..-6000 if score *TempAD Calc matches -5999..5999 run scoreboard players set @s SeatInputMove 5
execute if score *TempWS Calc matches ..-6000 if score *TempAD Calc matches ..-6000 run scoreboard players set @s SeatInputMove 6
execute if score *TempWS Calc matches -5999..5999 if score *TempAD Calc matches ..-6000 run scoreboard players set @s SeatInputMove 7
execute if score *TempWS Calc matches 6000.. if score *TempAD Calc matches ..-6000 run scoreboard players set @s SeatInputMove 8