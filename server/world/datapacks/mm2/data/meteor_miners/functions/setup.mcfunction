say Begun MM2 Datapack setup.

# game state entity. list of game states:
# starting. it should handle stopping lobby, level generation, player setup, countdown timer
# running. it handles entire game logic and code
# ending. it handles stopping game, collecting data and declaring victory, restarting lobby
# lobby. it handles lobby stuff
say [1/1]
kill @e[type=minecraft:area_effect_cloud,name=gamestate]
summon minecraft:area_effect_cloud 0 0 0 {CustomName:"{\"text\":\"gamestate\"}",Tags:[],Age:-2147483648,Duration:-1,WaitTime:-2147483648}

say MM2 Datapack setup complete!
