scoreboard objectives remove GameInfo
scoreboard objectives remove Calc
scoreboard objectives remove Constant

# run other setups
function meteor_miners:object/setup/delete
function meteor_miners:player/setup/delete
function meteor_miners:maths/setup/delete

# reschedule command to run instantly and after than kill the products of it
schedule function meteor_miners:schedule_ozero 0t
schedule function meteor_miners:kill_ozero 1t