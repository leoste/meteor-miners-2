execute unless score *Temp CubeWestId matches -1 if score @s CubeId = *Temp CubeWestId run function meteor_miners:player/tools/grab/disconnecting/east
execute unless score *Temp CubeEastId matches -1 if score @s CubeId = *Temp CubeEastId run function meteor_miners:player/tools/grab/disconnecting/west
execute unless score *Temp CubeUpId matches -1 if score @s CubeId = *Temp CubeUpId run function meteor_miners:player/tools/grab/disconnecting/down
execute unless score *Temp CubeDownId matches -1 if score @s CubeId = *Temp CubeDownId run function meteor_miners:player/tools/grab/disconnecting/up
execute unless score *Temp CubeNorthId matches -1 if score @s CubeId = *Temp CubeNorthId run function meteor_miners:player/tools/grab/disconnecting/south
execute unless score *Temp CubeSouthId matches -1 if score @s CubeId = *Temp CubeSouthId run function meteor_miners:player/tools/grab/disconnecting/north
execute unless entity @s[tag=updatingcore] run tag @s add updatingcore