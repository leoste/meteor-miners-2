# current connection state.
# 0 - no cubes selected. when you rightclick and it reaches nearby applicable cube, it targets it as connect_from
# 1 - connect_from selected. when you rightclick and it reaches nearby applicable cube, it targets it as connect_to and connects the two
scoreboard objectives add ConState dummy

# connect_from and connect_to cube ids
scoreboard objectives add ConCubeFromId dummy
scoreboard objectives add ConCubeToId dummy

# the direction in which cubes will be connected.
# 0 - east, 1 - west, 2 - down, 3 - up, 4 - south, 5 - north
scoreboard objectives add ConDirection dummy