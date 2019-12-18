# this is also part of the below-mentioned hacky fix
scoreboard players operation *Temp SlimeId = @s SlimeId

# run different actions a player might be doing
execute if entity @s[nbt={SelectedItem:{tag:{ItemType:"tool"}}}] run function meteor_miners:player/tools/on_tool

# this is a hacky fix to slimes getting stranded if player changes hands while looking at a block
execute unless entity @s[nbt={SelectedItem:{tag:{ItemType:"tool"}}}] as @e[type=minecraft:slime,name=rclickable] if score @s SlimeId = *Temp SlimeId run tp @s 0.0 0.0 0.0

execute if score @s ToolBlockState matches 1 run function meteor_miners:player/tools/blockhand/run

# rightclick feedback for testing
#execute if score @s PlayerRightClick matches 1.. run title @s actionbar "rightclick!!"

# could also subtract 1 instead of setting 1 to catch players up after they lag but might be very bad ingame
execute if score @s PlayerRightClick matches 1.. run scoreboard players set @s PlayerRightClick 0