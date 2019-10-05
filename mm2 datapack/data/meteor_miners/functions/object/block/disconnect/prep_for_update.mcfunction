tag @s add updatingcore
tag @s add disconnecting
execute if entity @s[tag=core] run tag @s add needsupdate
execute if score @s BlockId = *Temp BlockId run function meteor_miners:object/block/disconnect/cube