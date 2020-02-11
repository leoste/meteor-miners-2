scoreboard players set *Temp SeatInputMove 0
scoreboard players set *Temp SeatInputRotX 0
scoreboard players set *Temp SeatInputRotY 0
scoreboard players set *Temp SeatInputFire 0
scoreboard players operation *Temp SeatId = @s CubeCoreSeatId
execute as @e[type=minecart,name=seat] if score @s SeatId = *Temp SeatId run function meteor_miners:object/cube/update_structure/seat


# apply motions based on input

# straight force
scoreboard players set @s CubeStrForce 0
execute unless score *Temp SeatInputMove matches 0 unless score *Temp SeatInputMove matches 3..7 run scoreboard players operation @s CubeStrForce = @s CubeSouthForce
execute if score *Temp SeatInputMove matches 4..6 run scoreboard players operation @s CubeStrForce -= @s CubeNorthForce

# angular force
scoreboard players set @s CubeAngForce 0
execute if score *Temp SeatInputMove matches 2..4 run scoreboard players operation @s CubeAngForce -= @s CubeWestForce
execute if score *Temp SeatInputMove matches 6..8 run scoreboard players operation @s CubeAngForce = @s CubeEastForce

# up/down force
scoreboard players set @s CubeVerForce 0
execute if score *Temp SeatInputRotY matches ..-15000 run scoreboard players operation @s CubeVerForce -= @s CubeUpForce
execute if score *Temp SeatInputRotY matches 15000.. run scoreboard players operation @s CubeVerForce = @s CubeDownForce

# this will be used by particles and sounds lol
scoreboard players operation *Info CubeStrForce = @s CubeStrForce
scoreboard players operation *Info CubeAngForce = @s CubeAngForce
scoreboard players operation *Info CubeVerForce = @s CubeVerForce
scoreboard players operation *Info SeatInputRotY = *Temp SeatInputRotY
scoreboard players operation *Info SeatInputRotX = *Temp SeatInputRotX
scoreboard players operation *Info SeatInputFire = *Temp SeatInputFire