say MM2 Datapack setup begun.

# these commands will be useful later
# kill @e[type=minecraft:area_effect_cloud,name=gamer]
# summon minecraft:area_effect_cloud 0 0 0 {CustomName:"{\"text\":\"gamer\"}",Tags:["lobby"],Age:-2147483648,Duration:-1,WaitTime:-2147483648}

# game info objective. contains game info
scoreboard objectives add GameInfo dummy

# used for constant numbers
scoreboard objectives add Constant dummy

# game state. list of game states:
# 0 lobby. it handles lobby stuff
# 1 starting. it should handle stopping lobby, level generation, player setup, countdown timer
# 2 running. it handles entire game logic and code
# 3 ending. it handles stopping game, collecting data and declaring victory, restarting lobby
scoreboard players set *State GameInfo 0
scoreboard players set *lobby GameInfo 0
scoreboard players set *starting GameInfo 1
scoreboard players set *running GameInfo 2
scoreboard players set *ending GameInfo 3

scoreboard players set *16 Constant 16

# for debugging purposes
scoreboard objectives setdisplay sidebar GameInfo

# run other setups
execute run function meteor_miners:object/create_objectives
execute run function meteor_miners:lobby/create_objectives
execute run function meteor_miners:game/create_objectives

say MM2 Datapack setup complete!
