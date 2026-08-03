execute unless block ~ ~ ~ minecraft:water run return 0
execute as @n[tag=joao.barco.root] unless entity @s[tag=joao.barco.animation.vela_recolhida.playing] run function joao:barco/animations/vela_recolhida/play_exclusive

kill @e[tag=j_path_used,tag=!j_path]

summon marker ^ ^ ^-1.5 {Tags:["j_path","j_path_used"]}

execute store result score @s joao_posX_alvo run data get entity @n[distance=..2,tag=j_path] Pos[0] 100
execute store result score @s joao_posY_alvo run data get entity @n[distance=..2,tag=j_path] Pos[1] 100
execute store result score @s joao_posZ_alvo run data get entity @n[distance=..2,tag=j_path] Pos[2] 100

execute store result score @s joao_posX run data get entity @s Pos[0] 100
execute store result score @s joao_posY run data get entity @s Pos[1] 100
execute store result score @s joao_posZ run data get entity @s Pos[2] 100

scoreboard players operation @s joao_posX_alvo -= @s joao_posX
scoreboard players operation @s joao_posY_alvo -= @s joao_posY
scoreboard players operation @s joao_posZ_alvo -= @s joao_posZ

execute store result entity @s Motion[0] double 0.0005 run scoreboard players get @s joao_posX_alvo
execute store result entity @s Motion[2] double 0.0005 run scoreboard players get @s joao_posZ_alvo

tag @e[tag=j_path] remove j_path
kill @e[tag=j_path_used,tag=!j_path]
