# verify that the connection can be made
scoreboard players set *Temp BlockId -1
scoreboard players set *Temp BlockStyle -1
execute as @e[type=minecraft:area_effect_cloud,tag=cube] if score @s CubeId = *Temp FindCubeId run function meteor_miners:player/tools/grab/cube_say_info
execute as @e[type=minecraft:armor_stand,tag=block] run function meteor_miners:player/tools/grab/block_say_info

# forbid placement when the type of block already exists on the ship
scoreboard players set *TempBlocker Calc -1
execute if score *Temp BlockPurpose matches 3 as @e[type=minecraft:area_effect_cloud,tag=cube,scores={BlockPurpose=3}] if score @s CubeCoreId = *TempBlocker CubeCoreId run scoreboard players add *TempBlocker Calc 1

execute unless score *TempBlocker Calc matches 0.. unless score *Temp BlockStyle matches -1..0 unless score *Temp BlockPurpose matches 1 unless score *TempVerify Calc matches -1 run function meteor_miners:player/tools/grab/place

# player feedback
execute if score *TempVerify Calc matches -1 run function meteor_miners:text/actionbar/tools/block/fail_place_collide
execute unless score *TempVerify Calc matches -1 unless score *TempBlocker Calc matches 0.. unless score *Temp BlockStyle matches -1..0 if score *Temp BlockPurpose matches 1 run function meteor_miners:text/actionbar/tools/block/fail_place_core
execute unless score *TempVerify Calc matches -1 unless score *TempBlocker Calc matches 0.. if score *Temp BlockStyle matches -1..0 run function meteor_miners:text/actionbar/tools/block/fail_place_free
execute unless score *TempVerify Calc matches -1 if score *TempBlocker Calc matches 0.. run function meteor_miners:text/actionbar/tools/block/fail_place_blocker