# used to assign ids to new Cubes. increments each time a new Cube is created
scoreboard players set *Counter CubeId 0


# used for momentum calculations

# constant force acting against objects because le epic custom universe where that can happen. in 1/1000ths of block
scoreboard players set *universeDrag Constant 1000

# maximum speed allowed for anything. IN FULL BLOCKS
scoreboard players set *universeC Constant 64

# necessary for a fix
scoreboard players set *universeC-1 Constant 63