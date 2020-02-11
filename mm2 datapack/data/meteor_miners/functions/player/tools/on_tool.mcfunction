# right click fix
function meteor_miners:player/rclickfixer/run

execute store result score *Temp Calc run data get entity @s SelectedItem.tag.ToolType
execute if score *Temp Calc matches 1 run function meteor_miners:player/tools/grab/on_tool
execute if score *Temp Calc matches 2 run function meteor_miners:player/tools/rotate/on_tool
execute if score *Temp Calc matches 3 run function meteor_miners:player/tools/fire/on_tool