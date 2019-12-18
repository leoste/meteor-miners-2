function meteor_miners:player/cubefinder/run
execute unless score *Temp FindCubeId matches -1 run function meteor_miners:player/tools/grab/try_grab

#player feedback
execute if score *Temp FindCubeId matches -1 run function meteor_miners:text/actionbar/tools/block/fail_find