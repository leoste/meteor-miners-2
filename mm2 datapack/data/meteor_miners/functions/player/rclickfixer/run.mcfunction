# player isnt holding a block, so put cube to block he is looking at
#execute unless score *Temp FindCubeId matches -1 as @e[type=minecraft:area_effect_cloud,name=cube] if score @s CubeId = *Temp FindCubeId run function meteor_miners:player/rclickfixer/cube
#execute if score @s ToolBlockState matches 1 as @e[type=minecraft:area_effect_cloud,name=cube] if score @s CubeId = *Temp ToolBlockCubeId run function meteor_miners:player/rclickfixer/cube

#technically using FindDistance is incorrect because it is defined by cubefinder and isn't guaranteed to exist by rclickfixer's setup
scoreboard players set *Temp FindDistance 24
scoreboard players operation *Temp SlimeId = @s SlimeId
execute at @s anchored eyes rotated as @s run function meteor_miners:player/rclickfixer/recurse