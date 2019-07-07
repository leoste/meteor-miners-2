scoreboard players operation *Temp ToolBlockState = @s ToolBlockState
execute unless score *Temp ToolBlockState matches 1.. run function meteor_miners:player/tools/grab/find_grab
execute if score *Temp ToolBlockState matches 1.. run function meteor_miners:player/tools/grab/find_place