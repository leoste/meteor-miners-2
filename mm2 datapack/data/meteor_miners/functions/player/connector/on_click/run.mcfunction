# this is to also include when player has no score
scoreboard players operation *Temp ConState = @s ConState
execute unless score *Temp ConState matches 1.. run function meteor_miners:player/connector/on_click/state0
execute if score *Temp ConState matches 1.. run function meteor_miners:player/connector/on_click/state1