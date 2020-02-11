scoreboard objectives add SeatId dummy

# used for storing player's motions for analysis
scoreboard objectives add SeatMocapX dummy
scoreboard objectives add SeatMocapZ dummy

# just stores player's rotations
scoreboard objectives add SeatInputRotX dummy
scoreboard objectives add SeatInputRotY dummy

# reflects which of WASD was pressed. value ranges from 0 - 8, where
# 0 is no movement and 1-8 are movement directions counter-clockwise starting from y-rotation 0
scoreboard objectives add SeatInputMove dummy

scoreboard objectives add SeatInputFire dummy