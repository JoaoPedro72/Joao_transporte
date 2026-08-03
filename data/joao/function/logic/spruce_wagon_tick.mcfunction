execute unless entity @n[tag=joao.spruce_wagon.root,distance=..5] rotated ~ 0.0 positioned ^ ^ ^-1 run function joao:spruce_wagon/summon {args:{}}

execute as @n[tag=joao.spruce_wagon.root,distance=..4] at @s run rotate @s facing entity @n[type=horse,predicate=joao:spruce_wagon] feet
execute as @n[tag=joao.spruce_wagon.root,distance=..4] at @s rotated as @s run rotate @s ~ 0

execute as @n[tag=joao.spruce_wagon.root,distance=..4] at @s unless entity @n[type=horse,distance=..1,predicate=joao:spruce_wagon] run function joao:spruce_wagon/animations/run/next_frame
execute as @n[tag=joao.spruce_wagon.root,distance=..4] at @s unless entity @n[type=horse,distance=..1,predicate=joao:spruce_wagon] run tp @s ^ ^ ^0.2
execute as @n[tag=joao.spruce_wagon.root,distance=..4] at @s unless entity @n[type=horse,distance=..1,predicate=joao:spruce_wagon] run tp @s ^ ^ ^0.2
execute as @n[tag=joao.spruce_wagon.root,distance=..4] at @s unless entity @n[type=horse,distance=..1,predicate=joao:spruce_wagon] run tp @s ^ ^ ^0.2
execute as @n[tag=joao.spruce_wagon.root,distance=..4] at @s unless entity @n[type=horse,distance=..1,predicate=joao:spruce_wagon] run tp @s ^ ^ ^0.2
execute as @n[tag=joao.spruce_wagon.root,distance=..4] at @s unless entity @n[type=horse,distance=..1.5,predicate=joao:spruce_wagon] positioned as @n[type=horse,predicate=joao:spruce_wagon] run tp @s ^ ^ ^-0.8

data modify entity @n[tag=joao.spruce_wagon.root,distance=..4] Pos[1] set from entity @s Pos[1]