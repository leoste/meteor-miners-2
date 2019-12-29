# forward forces, straight forward stuff (haha c what i did there)
scoreboard players operation *Temp CubeSouthForce += @s CubeAvSouthForce
scoreboard players operation *Temp CubeNorthForce += @s CubeAvNorthForce

# left and right. depending on the thruster position this should have different effects... yea man ik, lucky the only thing to consider is cubecorez
execute if score @s CubeCoreZ matches 0.. run scoreboard players operation *Temp CubeWestForce += @s CubeAvWestForce
execute unless score @s CubeCoreZ matches 0.. run scoreboard players operation *Temp CubeEastForce += @s CubeAvWestForce
execute if score @s CubeCoreZ matches 0.. run scoreboard players operation *Temp CubeEastForce += @s CubeAvEastForce
execute unless score @s CubeCoreZ matches 0.. run scoreboard players operation *Temp CubeWestForce += @s CubeAvEastForce

# same deal here
scoreboard players operation *Temp CubeUpForce += @s CubeAvUpForce
scoreboard players operation *Temp CubeDownForce += @s CubeAvDownForce