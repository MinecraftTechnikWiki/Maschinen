# Das Punkte-Ziel wird entfernt.
scoreboard objectives remove PZOfRezM.1Fort

# Spieler die irgend einen Gegenstand für den Ofen im Inventar besitzen, bekommen alle Gegenstände aus der Aliasliste entfernt.
clear @a[nbt={Inventory:[{tag:{EigOfRezM.1Alle:true} } ] }] #ofen-rezeptmaschine:v1rezepte

# Der Ofen wird entfernt.
setblock ~ ~1 ~1 minecraft:air replace

# Damit der Ofen beim entfernen nichts droppt werden zuerst die Gegenstände gelöscht und danach die Erfahrungspunkte.
execute at @e[type=minecraft:item_frame,tag=EtiOfRezM.1Ofen] run data remove block ~ ~-1 ~ Items
execute at @e[type=minecraft:item_frame,tag=EtiOfRezM.1Ofen] run data merge block ~ ~-1 ~ {RecipesUsed:{"minecraft:stone":0} }
execute at @e[type=minecraft:item_frame,tag=EtiOfRezM.1Ofen] if block ~ ~-1 ~ minecraft:furnace run setblock ~ ~-1 ~ minecraft:air replace

# Alle gedroppten Gegenstände bekommen das Etikett und alle Rahmen und gedroppten Gegenstände werden gelöscht.
tag @e[type=minecraft:item,nbt={Item:{tag:{EigOfRezM.1Alle:true} } }] add EtiOfRezM.1Alle
kill @e[tag=EtiOfRezM.1Alle]
