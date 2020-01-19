execute if entity @s[scores={BlockType=1}] run function meteor_miners:object/block/tiny/on_rotate/run
execute if entity @s[scores={BlockType=2}] run function meteor_miners:object/block/medium/on_rotate/run
execute if entity @s[scores={BlockType=3}] run function meteor_miners:object/block/slope/on_rotate/run
execute if entity @s[scores={BlockType=6}] run function meteor_miners:object/block/corner/on_rotate/run
execute if entity @s[scores={BlockType=8}] run function meteor_miners:object/block/core/on_rotate/run
execute if entity @s[scores={BlockType=9}] run function meteor_miners:object/block/cabin/on_rotate/run
execute if entity @s[scores={BlockType=10}] run function meteor_miners:object/block/emp/on_rotate/run
execute if entity @s[scores={BlockType=11}] run function meteor_miners:object/block/rocket_small/on_rotate/run
execute if entity @s[scores={BlockType=12}] run function meteor_miners:object/block/rocket_tiny/on_rotate/run
execute if entity @s[scores={BlockType=13}] run function meteor_miners:object/block/gun_tiny/on_rotate/run

function meteor_miners:object/block/give_cube_data