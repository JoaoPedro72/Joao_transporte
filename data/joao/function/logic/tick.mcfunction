execute as @e[nbt={equipment:{saddle:{}}}] unless predicate joao:tem_passageiro run effect give @s slowness 1 255 true

execute as @e[tag=joao.barco,tag=joao.novo] at @s run function joao:barco/summon {args:{}}
execute as @e[tag=joao.barco,tag=joao.novo] at @s run tag @s remove joao.novo

