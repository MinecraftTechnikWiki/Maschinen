# die drei Punkte-Ziele werden entfernt.
scoreboard objectives remove PZBrRezM.2Fort
scoreboard objectives remove PZBrRezM.2Dau
scoreboard objectives remove PZBrRezM.2Zut

# Der NBT-Speicher wird freigeräumt.
data remove storage braustand-rezeptmaschine:v2daten "EigBrRezM.2Trank"

# Wenn sich mindestens ein Braugegenstand im Inventar des Spielers befindet, werden sämtliche Braugegenstände gelöscht.
clear @a[nbt={Inventory:[{tag:{EigBrRezM.2Alle:true} } ] }] #braustand-rezeptmaschine:v2rezepte

# Damit der Spender-Braustand nichts droppt, werden zuvor alle Gegenstände gelöscht, bevor er selbst gelöscht wird.
execute at @e[type=minecraft:item_frame,tag=EtiBrRezM.2Spender] run data remove block ~ ~-1 ~ Items
execute at @e[type=minecraft:item_frame,tag=EtiBrRezM.2Spender] if block ~ ~-1 ~ minecraft:dropper run setblock ~ ~-1 ~ minecraft:air replace

# Alle gedroppten Braugegenstände und Rahmen werden gelöscht.
tag @e[type=minecraft:item,nbt={Item:{tag:{EigBrRezM.2Alle:true} } }] add EtiBrRezM.2Alle
kill @e[tag=EtiBrRezM.2Alle]
