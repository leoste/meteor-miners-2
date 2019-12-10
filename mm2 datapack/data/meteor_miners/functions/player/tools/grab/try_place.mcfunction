# verify that the connection can be made
scoreboard players set *Temp BlockId -1
scoreboard players set *Temp BlockStyle -1
execute as @e[type=minecraft:area_effect_cloud,name=cube] if score @s CubeId = *Temp FindCubeId run scoreboard players operation *Temp BlockId = @s BlockId
execute as @e[type=minecraft:armor_stand,name=block] if score @s BlockId = *Temp BlockId run scoreboard players operation *Temp BlockStyle = @s BlockStyle

execute unless score *Temp BlockStyle matches -1..0 run function meteor_miners:player/tools/grab/place