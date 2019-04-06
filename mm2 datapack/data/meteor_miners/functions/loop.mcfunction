execute if score *State GameInfo = *lobby Constant run function meteor_miners:lobby/loop
execute if score *State GameInfo = *starting Constant run function meteor_miners:game/starting
execute if score *State GameInfo = *running Constant run function meteor_miners:game/running
execute if score *State GameInfo = *ending Constant run function meteor_miners:game/ending