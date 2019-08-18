scoreboard players operation @s CubeWestId = *Temp7 CubeId
scoreboard players operation @s CubeNorthId = *Temp6 CubeId
scoreboard players operation @s CubeUpId = *Temp4 CubeId
scoreboard players set @s CubeWeight 45

# implement seat and connect it to the core
scoreboard players operation @s SeatId = *Counter SeatId
# in the future might be necessary to spawn marked seat and do stuff to it too but i dont think so necessarily
function meteor_miners:object/seat/create/seat

function meteor_miners:object/block/core_on_create_final