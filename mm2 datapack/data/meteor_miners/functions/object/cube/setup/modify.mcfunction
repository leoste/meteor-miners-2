# used to assign ids to new Cubes. increments each time a new Cube is created
scoreboard players set *Counter CubeId 0


# used for momentum calculations

# force acting against objects to slow them down in 1/1000ths of block. at 0 b/s its 0% considered and at C b/s its 100%.
scoreboard players set *universeDrag Constant 2800

# maximum speed allowed for anything. IN FULL BLOCKS and in b/t (i.e 1 b/t is 20 b/s)
# also hehe this isn't actually used in calculations anymore since it's just 1 :/ tough luck kiddo
scoreboard players set *universeC Constant 1

# VERY ROUGH APPROXIMATION
# 1 thousandths
scoreboard players set *360/2PI Constant 57296
# 1 millionths
scoreboard players set *2PI/360m Constant 17453