function meteor_miners:player/tools/find_core
scoreboard players operation *Temp1 CubeCoreId = *Temp CubeCoreId
execute if score *TempLock Calc matches 0 run function meteor_miners:player/tools/grab/identify_grab
#user feedback when grabbing fails
execute unless score *TempLock Calc matches 0 run function meteor_miners:text/actionbar/tools/block/fail_pick