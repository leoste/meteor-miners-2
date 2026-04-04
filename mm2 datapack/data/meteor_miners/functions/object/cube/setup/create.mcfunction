# Cube id. unique id given to each Cube
scoreboard objectives add CubeId dummy
scoreboard objectives add CubeIdTemp dummy

# id of the core of the bigger structure this cube is a part of
scoreboard objectives add CubeCoreId dummy

# Cube face ids. says what other Cube connects to this face.
# -1 = no cube connected yet
# -2 = no cube can be connected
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

# cube max core coordinates. core cube stores this as a reference to its bounds.
scoreboard objectives add CubeCoreMinX dummy
scoreboard objectives add CubeCoreMaxX dummy
scoreboard objectives add CubeCoreMinY dummy
scoreboard objectives add CubeCoreMaxY dummy
scoreboard objectives add CubeCoreMinZ dummy
scoreboard objectives add CubeCoreMaxZ dummy
# maximum and minimum distance from core (counting absolute coords)
scoreboard objectives add CubeCoreMinR dummy
scoreboard objectives add CubeCoreMaxR dummy

# cube max core coordinate id-s. the cubes at each maximum coordinate.
scoreboard objectives add CubeCoreMinXId dummy
scoreboard objectives add CubeCoreMaxXId dummy
scoreboard objectives add CubeCoreMinYId dummy
scoreboard objectives add CubeCoreMaxYId dummy
scoreboard objectives add CubeCoreMinZId dummy
scoreboard objectives add CubeCoreMaxZId dummy

# momentum calculations
scoreboard objectives add CubeStrForce dummy
scoreboard objectives add CubeAngForce dummy
scoreboard objectives add CubeVerForce dummy
scoreboard objectives add CubeStrSpeed dummy
scoreboard objectives add CubeAngSpeed dummy
scoreboard objectives add CubeVerSpeed dummy
scoreboard objectives add CubeWeight dummy
scoreboard objectives add CubeTotalWeight dummy
#momentum hackfix
scoreboard objectives add CubeStrSpeedOld dummy
scoreboard objectives add CubeAngSpeedOld dummy
scoreboard objectives add CubeVerSpeedOld dummy

# force calculations
scoreboard objectives add CubeNorthForce dummy
scoreboard objectives add CubeSouthForce dummy
scoreboard objectives add CubeEastForce dummy
scoreboard objectives add CubeWestForce dummy
scoreboard objectives add CubeUpForce dummy
scoreboard objectives add CubeDownForce dummy
scoreboard objectives add CubeAvNorthForce dummy
scoreboard objectives add CubeAvSouthForce dummy
scoreboard objectives add CubeAvEastForce dummy
scoreboard objectives add CubeAvWestForce dummy
scoreboard objectives add CubeAvUpForce dummy
scoreboard objectives add CubeAvDownForce dummy