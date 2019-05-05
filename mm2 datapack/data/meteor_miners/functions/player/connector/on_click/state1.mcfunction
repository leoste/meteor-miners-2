function meteor_miners:player/cubefinder/run
# add part to check if targetted side is opposite of merge direction
# add part to check if cube isnt same block as source
# also add part that checks if cube has connectable tag or something
execute unless score *Temp FindCubeId matches -1 run function meteor_miners:player/connector/on_click/cube1
