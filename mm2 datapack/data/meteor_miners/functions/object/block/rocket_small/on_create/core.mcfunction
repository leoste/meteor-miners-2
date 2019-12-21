scoreboard players operation @s CubeNorthId = *Temp1 CubeId

scoreboard players set @s CubeWeight 80

# force that this can generate
scoreboard players set @s CubeAvSouthForce 13000
scoreboard players set @s CubeAvNorthForce 0
scoreboard players set @s CubeAvWestForce 1000
scoreboard players set @s CubeAvEastForce 1000
scoreboard players set @s CubeAvUpForce 1000
scoreboard players set @s CubeAvDownForce 1000

function meteor_miners:object/block/core_on_create_final