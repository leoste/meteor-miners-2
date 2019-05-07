# these commands will be useful later
# kill @e[type=minecraft:area_effect_cloud,name=gamer]
# summon minecraft:area_effect_cloud 0 0 0 {CustomName:"{\"text\":\"gamer\"}",Tags:["lobby"],Age:-2147483648,Duration:-1,WaitTime:-2147483648}

# game info objective. contains game info
scoreboard objectives add GameInfo dummy

# used for constant numbers
scoreboard objectives add Constant dummy

# for calculations using temps
scoreboard objectives add Calc dummy

# for debugging purposes
scoreboard objectives setdisplay sidebar GameInfo

# run other setups
function meteor_miners:object/setup/create
function meteor_miners:player/setup/create
function meteor_miners:maths/setup/create

# summon the entity used for simulating complex calculations and other measurements which require temporary entity
# this is because it's more efficient to almost have it and teleport it around rather than summon and kill it constantly
function meteor_miners:schedule_ozero