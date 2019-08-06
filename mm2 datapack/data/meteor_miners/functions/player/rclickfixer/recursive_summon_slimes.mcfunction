summon minecraft:slime 0.0 0.0 0.0 {CustomName:"\"rclickable\"",NoAI:1,NoGravity:1,Invulnerable:1,Size:1,Silent:1,ActiveEffects:[{Id:14,Amplifier:0,Duration:20000000,ShowParticles:0b}]}
scoreboard players remove *Temp1 Calc 1
execute if score *Temp1 Calc matches 1.. run function meteor_miners:player/rclickfixer/recursive_summon_slimes