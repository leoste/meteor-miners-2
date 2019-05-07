# note for use elsewhere: this datapack relies on 0,0 being loaded at all times.

# where data moves. use names *Input1, *Input2, ... to put data in, get them with Output1, Output2 etc.
# how many inputs or outputs exist depends on the particular function
# note: store data before running a maths function and get information out after
scoreboard objectives add MathsIO dummy

function maths:schedule_summon_maths