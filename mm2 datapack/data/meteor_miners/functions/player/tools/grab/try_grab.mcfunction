function meteor_miners:player/tools/find_core

# only grab blocks that arent locked and that arent connected to anything else.
execute if score *TempLock Calc matches 0 if score *Temp CubeId = *Temp CubeCoreId run function meteor_miners:player/tools/grab/grab