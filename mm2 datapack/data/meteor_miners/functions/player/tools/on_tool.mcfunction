execute store result score *Temp Calc run data get entity @s SelectedItem.tag.ToolType
execute if score *Temp Calc matches 1 run function meteor_miners:player/tools/grab/on_tool
execute if score *Temp Calc matches 2 run function meteor_miners:player/tools/rotate/on_tool
execute if score *Temp Calc matches 3 run function meteor_miners:player/tools/weld/on_tool

execute if score @s ToolBlockState matches 1 run function meteor_miners:player/tools/blockhand/run