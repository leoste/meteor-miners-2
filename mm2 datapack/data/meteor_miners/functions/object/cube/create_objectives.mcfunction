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

# Cube core coordinates. The coordinates of the cube relative to its core.
scoreboard objectives add CubeCoreX dummy
scoreboard objectives add CubeCoreY dummy
scoreboard objectives add CubeCoreZ dummy
scoreboard objectives add CubeCoreXTemp dummy
scoreboard objectives add CubeCoreYTemp dummy
scoreboard objectives add CubeCoreZTemp dummy

# used to assign ids to new Cubes. increments each time a new Cube is created
scoreboard players set *Counter CubeId 0