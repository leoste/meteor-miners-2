# when disconnecting a block, there are two things to take care of.
# 1) break all ties this block has
# 2) do the same thing for all blocks that got disconnected from CubeCore as a result (makes things complicated!!!)

scoreboard players operation *Temp BlockId = @s BlockId
scoreboard players operation *Temp CubeCoreId = @s CubeCoreId

# does two things. 1) all cubes belonging to this structure get updatingcore and disconnecting tags 2) all cubes belonging to block being disconnected break their ties
execute as @e[type=minecraft:area_effect_cloud,name=cube] if score @s CubeCoreId = *Temp CubeCoreId run function meteor_miners:object/block/disconnect/prep_for_update

# rescan starting with CubeCore and remove "disconnecting" tag from all cubes that can still be reached. cubes that cant be reached, need to be disconnected
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=core,tag=updatingcore] if score @s CubeId = *Temp CubeCoreId run function meteor_miners:object/block/disconnect/rescan/cube

# break the ties of the other blocks that no longer are connected too
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=core,tag=disconnecting] run function meteor_miners:object/block/disconnect/second_disconnect

# take CubeCoreId and force that cube to recalculate
# reset own CubeCoreId to right one, maybe just recalculate on core
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=core,tag=needsupdate] run function meteor_miners:object/cube/update_coreid/core

tag @e[type=minecraft:area_effect_cloud,name=cube,tag=needsupdate] remove needsupdate

scoreboard players operation *Temp BlockId = @s BlockId