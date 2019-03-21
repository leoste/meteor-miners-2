# Cube id. unique id given to each Cube
scoreboard objectives add CubeId dummy
scoreboard objectives add CubeIdTemp dummy

# id of the core of the bigger structure this cube is a part of
scoreboard objectives add CubeCoreId dummy

# Cube face ids. says what other Cube connects to this face.
scoreboard objectives add CubeNorthId dummy
scoreboard objectives add CubeSouthId dummy
scoreboard objectives add CubeEastId dummy
scoreboard objectives add CubeWestId dummy
scoreboard objectives add CubeUpId dummy
scoreboard objectives add CubeDownId dummy

# used to assign ids to new Cubes. increments each time a new Cube is created
scoreboard players set *Counter CubeId 0