scoreboard players operation *Temp SlimeId = @s SlimeId
scoreboard players set *Temp1 SlimeId 0
execute as @e[type=minecraft:slime,name=rclickable] if score @s SlimeId = *Temp SlimeId run scoreboard players set *Temp1 SlimeId 1
execute if score *Temp1 SlimeId matches 0 run function meteor_miners:player/rclickfixer/player_spawn