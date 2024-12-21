# Das Punkte-Ziel wird entfernt.
scoreboard objectives remove PZOfRezM.1Fort

# Alle Gegenstände die für die Rezeptmaschine benötigt wurden, werden entfernt. Ebenso die Schmelzprodukte davon.
clear @a *[minecraft:custom_data~{EigOfRezM.1Alle:true}]
clear @a[distance=..15] minecraft:stone 64
clear @a[distance=..15] minecraft:gold_ingot 64
clear @a[distance=..15] minecraft:charcoal 64
clear @a[distance=..15] minecraft:bucket 3

# Der Ofen wird entfernt.
setblock ~ ~1 ~1 minecraft:air replace

# Damit der Ofen beim entfernen nichts droppt werden zuerst die Gegenstände gelöscht und danach die Erfahrungspunkte.
execute at @e[type=minecraft:item_frame,tag=EtiOfRezM.1Ofen] run data remove block ~ ~-1 ~ Items
execute at @e[type=minecraft:item_frame,tag=EtiOfRezM.1Ofen] run data merge block ~ ~-1 ~ {RecipesUsed:{"minecraft:stone":0} }
execute at @e[type=minecraft:item_frame,tag=EtiOfRezM.1Ofen] if block ~ ~-1 ~ minecraft:furnace run setblock ~ ~-1 ~ minecraft:air replace

# Alle gedroppten Gegenstände bekommen das Etikett und alle Rahmen und gedroppten Gegenstände werden gelöscht.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigOfRezM.1Alle:true}] run kill @s
kill @e[tag=EtiOfRezM.1Alle]
