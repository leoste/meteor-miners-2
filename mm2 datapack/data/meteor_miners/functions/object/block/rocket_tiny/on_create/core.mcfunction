scoreboard players operation @s CubeNorthId = *Temp1 CubeId

scoreboard players set @s CubeWeight 80

# force that this can generate
scoreboard players set @s CubeAvSouthForce 5000
scoreboard players set @s CubeAvNorthForce 0
scoreboard players set @s CubeAvWestForce 0
scoreboard players set @s CubeAvEastForce 0
scoreboard players set @s CubeAvUpForce 2500
scoreboard players set @s CubeAvDownForce 2500

function meteor_miners:object/block/core_on_create_final