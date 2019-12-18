execute if score @s ToolBlockState matches 1.. run function meteor_miners:player/tools/rotate/rotate

#player feedback
execute unless score @s ToolBlockState matches 1.. run function meteor_miners:text/actionbar/tools/block/fail_rotate