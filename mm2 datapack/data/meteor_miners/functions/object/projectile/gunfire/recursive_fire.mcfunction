particle minecraft:dripping_lava ~ ~ ~ 0 0 0 1 1 normal @a

scoreboard players remove *TempGunfire Calc 1
execute if score *TempGunfire Calc matches 1.. positioned ^ ^ ^0.125 run function meteor_miners:object/projectile/gunfire/recursive_fire