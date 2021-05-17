# Das Punkte-Ziel wird entfernt.
scoreboard objectives remove PZBrRezM.1Fort

# Wenn der Spieler mindestens einen Gegenstand mit der bestimmten Eigenschaft besitzt, werden alle Gegenstände vom Alias entfernt.
clear @a[nbt={Inventory:[{tag:{EigBrRezM.1Alle:true} } ] }] #braustand-rezeptmaschine:v1rezepte

# Der Braustand und alle anderen unter Rahmen werden entfernt.
setblock ~ ~1 ~1 minecraft:air replace
execute at @e[type=minecraft:item_frame,tag=EtiBrRezM.1Alle] if block ~ ~-1 ~ minecraft:brewing_stand run setblock ~ ~-1 ~ minecraft:air replace

# Drops bekommen das Etikett und alle Drops und Rahmen werden gelöscht.
tag @e[type=minecraft:item,nbt={Item:{tag:{EigBrRezM.1Alle:true} } }] add EtiBrRezM.1Alle
kill @e[tag=EtiBrRezM.1Alle]
