# something to tp blocks that need to do so
execute if score *Temp FindCubeId matches -1 run function meteor_miners:player/tools/grab/drop
execute unless score *Temp FindCubeId matches -1 run function meteor_miners:player/tools/grab/try_place