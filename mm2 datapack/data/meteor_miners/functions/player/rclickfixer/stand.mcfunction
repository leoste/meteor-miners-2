execute as @e[type=minecraft:slime,tag=rclickable] if score @s SlimeId = *Temp SlimeId run tp @s ~ ~ ~
scoreboard players set *Temp FindDistance -2