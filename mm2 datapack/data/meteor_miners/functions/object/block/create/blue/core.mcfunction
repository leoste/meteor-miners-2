function meteor_miners:object/block/create/block
scoreboard players set *Temp BlockStyle 1
execute as @e[type=minecraft:armor_stand,name="create_block"] run function meteor_miners:object/block/core/on_create/run