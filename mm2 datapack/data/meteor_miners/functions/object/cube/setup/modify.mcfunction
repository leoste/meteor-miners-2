# used to assign ids to new Cubes. increments each time a new Cube is created
scoreboard players set *Counter CubeId 0


# used for momentum calculations

# force acting against objects to slow them down in 1/1000ths of block. at 0 b/s its 0% considered and at C b/s its 100%.
scoreboard players set *universeDrag Constant 56000

# maximum speed allowed for anything. IN FULL BLOCKS
scoreboard players set *universeC Constant 32

# necessary for a fix
scoreboard players set *universeC-1 Constant 31

# VERY ROUGH APPROXIMATION
scoreboard players set *360/2PI Constant 57296