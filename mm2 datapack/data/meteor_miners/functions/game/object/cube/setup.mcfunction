# Cube id. unique id given to each Cube
scoreboard objectives remove CubeId
scoreboard objectives add CubeId dummy

# Cube face ids. says what other Cube connects to this face.
scoreboard objectives remove CubeNorthId
scoreboard objectives add CubeNorthId dummy
scoreboard objectives remove CubeNorthIdTemp
scoreboard objectives add CubeNorthIdTemp dummy

scoreboard objectives remove CubeSouthId
scoreboard objectives add CubeSouthId dummy
scoreboard objectives remove CubeSouthIdTemp
scoreboard objectives add CubeSouthIdTemp dummy

scoreboard objectives remove CubeEastId
scoreboard objectives add CubeEastId dummy
scoreboard objectives remove CubeEastIdTemp
scoreboard objectives add CubeEastIdTemp dummy

scoreboard objectives remove CubeWestId
scoreboard objectives add CubeWestId dummy
scoreboard objectives remove CubeWestIdTemp
scoreboard objectives add CubeWestIdTemp dummy

scoreboard objectives remove CubeUpId
scoreboard objectives add CubeUpId dummy
scoreboard objectives remove CubeUpIdTemp
scoreboard objectives add CubeUpIdTemp dummy

scoreboard objectives remove CubeDownId
scoreboard objectives add CubeDownId dummy
scoreboard objectives remove CubeDownIdTemp
scoreboard objectives add CubeDownIdTemp dummy

# used to assign ids to new Cubes. increments each time a new Cube is created
scoreboard players set *Counter CubeId 0