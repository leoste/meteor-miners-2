# Cube id. unique id given to each Cube
scoreboard objectives remove CubeId
scoreboard objectives add CubeId dummy

scoreboard objectives remove CubeIdTemp
scoreboard objectives add CubeIdTemp dummy
scoreboard objectives remove CubeIdTemp2
scoreboard objectives add CubeIdTemp2 dummy

# Cube face ids. says what other Cube connects to this face.
scoreboard objectives remove CubeNorthId
scoreboard objectives add CubeNorthId dummy

scoreboard objectives remove CubeSouthId
scoreboard objectives add CubeSouthId dummy

scoreboard objectives remove CubeEastId
scoreboard objectives add CubeEastId dummy

scoreboard objectives remove CubeWestId
scoreboard objectives add CubeWestId dummy

scoreboard objectives remove CubeUpId
scoreboard objectives add CubeUpId dummy

scoreboard objectives remove CubeDownId
scoreboard objectives add CubeDownId dummy

# used to assign ids to new Cubes. increments each time a new Cube is created
scoreboard players set *Counter CubeId 0