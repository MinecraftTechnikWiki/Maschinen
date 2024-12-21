# Die drei Punkte-Ziele werden entfernt.
scoreboard objectives remove PZBrRezM.2Fort
scoreboard objectives remove PZBrRezM.2Dau
scoreboard objectives remove PZBrRezM.2Zut

# Der Datenspeicher wird freigeräumt.
data remove storage braustand-rezeptmaschine:v2daten "EigBrRezM.2Trank"

# Alle Gegenstände die für die Rezeptmaschine benötigt wurden, werden entfernt. Ebenso die Brauprodukte davon.
clear @a *[minecraft:custom_data~{EigBrRezM.2Alle:true}]
clear @a[distance=..15] minecraft:lingering_potion 64
clear @a[distance=..15] minecraft:splash_potion 64
clear @a[distance=..15] minecraft:potion 64

# Damit der Spender-Braustand nichts droppt, werden zuvor alle Gegenstände gelöscht, bevor er selbst gelöscht wird.
execute at @e[type=minecraft:item_frame,tag=EtiBrRezM.2Spender] run data remove block ~ ~-1 ~ Items
execute at @e[type=minecraft:item_frame,tag=EtiBrRezM.2Spender] if block ~ ~-1 ~ minecraft:dropper run setblock ~ ~-1 ~ minecraft:air replace

# Alle gedroppten Braugegenstände und Rahmen werden gelöscht.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigBrRezM.2Alle:true}] run kill @s
kill @e[tag=EtiBrRezM.2Alle]
