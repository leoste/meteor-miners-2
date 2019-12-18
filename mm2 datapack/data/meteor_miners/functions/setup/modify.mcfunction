# game state. list of game states:
# 0 lobby. it handles lobby stuff
# 1 starting. it should handle stopping lobby, level generation, player setup, countdown timer
# 2 running. it handles entire game logic and code
# 3 ending. it handles stopping game, collecting data and declaring victory, restarting lobby
scoreboard players set *State GameInfo 0
scoreboard players set *lobby Constant 0
scoreboard players set *starting Constant 1
scoreboard players set *running Constant 2
scoreboard players set *ending Constant 3

scoreboard players set *-1 Constant -1
scoreboard players set *2 Constant 2
scoreboard players set *16 Constant 16
scoreboard players set *1000 Constant 1000
scoreboard players set *1000000 Constant 1000000
scoreboard players set *68 Constant 68
scoreboard players set *69 Constant 69
scoreboard players set *70 Constant 70
scoreboard players set *180 Constant 180
scoreboard players set *90 Constant 90

# run other setups
function meteor_miners:object/setup/modify
function meteor_miners:player/setup/modify
function meteor_miners:maths/setup/modify