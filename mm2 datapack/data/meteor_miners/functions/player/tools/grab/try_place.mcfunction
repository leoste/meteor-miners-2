# verify that the connection can be made
scoreboard players set *Temp BlockId -1
scoreboard players set *Temp BlockStyle -1
execute as @e[type=minecraft:area_effect_cloud,tag=cube] if score @s CubeId = *Temp FindCubeId run scoreboard players operation *Temp BlockId = @s BlockId
execute as @e[type=minecraft:armor_stand,tag=block] run function meteor_miners:player/tools/grab/block_say_info

execute unless score *Temp BlockStyle matches -1..0 unless score *Temp BlockPurpose matches 1 unless score *TempVerify Calc matches -1 run function meteor_miners:player/tools/grab/place

# player feedback
execute if score *TempVerify Calc matches -1 run function meteor_miners:text/actionbar/tools/block/fail_place_collide
execute unless score *Temp BlockStyle matches -1..0 if score *Temp BlockPurpose matches 1 unless score *TempVerify Calc matches -1 run function meteor_miners:text/actionbar/tools/block/fail_place_core
execute if score *Temp BlockStyle matches -1..0 run function meteor_miners:text/actionbar/tools/block/fail_place_free