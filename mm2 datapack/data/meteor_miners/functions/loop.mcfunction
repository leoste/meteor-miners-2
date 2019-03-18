execute if score *State GameInfo = *lobby GameInfo run function meteor_miners:lobby/loop
execute if score *State GameInfo = *starting GameInfo run function meteor_miners:game/starting
execute if score *State GameInfo = *running GameInfo run function meteor_miners:game/running
execute if score *State GameInfo = *ending GameInfo run function meteor_miners:game/ending
