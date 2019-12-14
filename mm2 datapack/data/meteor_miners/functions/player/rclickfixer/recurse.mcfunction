scoreboard players remove *Temp FindDistance 1
execute if score *Temp FindDistance matches 0.. positioned ^ ^ ^0.25 run function meteor_miners:player/rclickfixer/step
execute if score *Temp FindDistance matches -1 as @e[type=minecraft:slime,name=rclickable] if score @s SlimeId = *Temp SlimeId run tp @s 0.0 0.0 0.0