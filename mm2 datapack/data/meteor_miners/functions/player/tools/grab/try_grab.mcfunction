function meteor_miners:player/tools/find_core

# insert code here to check if block forbids being grabbed

# only grab blocks that arent connected to anything else.
execute if score *Temp CubeId = *Temp CubeCoreId run function meteor_miners:player/tools/grab/grab