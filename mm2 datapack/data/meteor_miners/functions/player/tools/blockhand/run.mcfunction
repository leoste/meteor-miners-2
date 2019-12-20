function meteor_miners:player/cubefinder/run

# something to tp blocks that need to do so
scoreboard players operation *Temp ToolBlockCubeId = @s ToolBlockCubeId

execute if score *Temp FindCubeId matches -1 run function meteor_miners:player/tools/blockhand/nocubes
execute unless score *Temp FindCubeId matches -1 run function meteor_miners:player/tools/blockhand/cubes

execute as @e[distance=..6,type=minecraft:area_effect_cloud,name=cube,tag=core,scores={BlockPurpose=1}] at @s rotated as @s positioned ^ ^ ^1 run function meteor_miners:object/cube/particle/dot