# Falls der Slot für den Ziel-Gegenstand belegt ist, wird die Anzahl der belegten Slots um eins reduziert, um diesen Slot nicht mitzuzählen.
execute if data block ~ ~ ~ {Items:[{Slot:15b}]} run scoreboard players remove VarWeRezM.2Slots PZWeRezM.2Rezept 1

# Wenn sieben belegte Slots vorliegen, wird das Rezept1 geprüft und ein Wert gesetzt.
execute if score VarWeRezM.2Slots PZWeRezM.2Rezept matches 7 if data block ~ ~ ~ {Items:[{Slot:3b,id:"minecraft:gold_ingot",count:1},{Slot:10b,id:"minecraft:gold_ingot",count:1},{Slot:11b,id:"minecraft:red_wool",count:1},{Slot:12b,id:"minecraft:gold_ingot",count:1},{Slot:19b,id:"minecraft:gold_ingot",count:1},{Slot:20b,id:"minecraft:gold_ingot",count:1},{Slot:21b,id:"minecraft:gold_ingot",count:1}]} run scoreboard players set @s PZWeRezM.2Rezept 1

# Wenn neun belegte Slots vorliegen, wird das Rezept2 geprüft und ein Wert gesetzt.
execute if entity @s[scores={PZWeRezM.2Rezept=0}] if score VarWeRezM.2Slots PZWeRezM.2Rezept matches 9 if data block ~ ~ ~ {Items:[{Slot:1b,id:"minecraft:emerald_block",count:1},{Slot:2b,id:"minecraft:emerald_block",count:1},{Slot:3b,id:"minecraft:emerald_block",count:1},{Slot:10b,id:"minecraft:emerald_block",count:1},{Slot:11b,id:"minecraft:emerald_block",count:1},{Slot:12b,id:"minecraft:emerald_block",count:1},{Slot:19b,id:"minecraft:emerald_block",count:1},{Slot:20b,id:"minecraft:emerald_block",count:1},{Slot:21b,id:"minecraft:emerald_block",count:1}]} run scoreboard players set @s PZWeRezM.2Rezept 2

# Wenn ein belegter Slot vorliegen, wird das Rezept3 geprüft und ein Wert gesetzt.
execute if entity @s[scores={PZWeRezM.2Rezept=0}] if score VarWeRezM.2Slots PZWeRezM.2Rezept matches 1 if data block ~ ~ ~ {Items:[{Slot:11b,id:"minecraft:emerald_block",count:1,components:{"minecraft:custom_data":{EigWeRezM.2BlockBlock:true} } }]} run scoreboard players set @s PZWeRezM.2Rezept 3

# Falls kein Rezept gefunden wurde, so wird der Ziel-Gegenstand gelöscht, da das Rezept nicht mehr zutrifft. Ansonsten wird die Rezepte-Funktion geladen.
execute if entity @s[tag=EtiWeRezM.2Rezept,scores={PZWeRezM.2Rezept=0}] run item replace block ~ ~ ~ container.15 with minecraft:air
execute if entity @s[tag=!EtiWeRezM.2Rezept,scores={PZWeRezM.2Rezept=1..}] run function werkbank-rezeptmaschine:v2rezepte

# Wenn das Rezept gefunden wurde und der Ziel-Gegenstand fehlt, so muss dieser entnommen worden sein und es wird ein Etikett vergeben.
execute if entity @s[tag=EtiWeRezM.2Rezept,scores={PZWeRezM.2Rezept=1..}] unless data block ~ ~ ~ {Items:[{Slot:15b}]} run tag @s add EtiWeRezM.2Entnommen

# Die 3x3-Slots werden komplett frei gemacht.
execute if entity @s[tag=EtiWeRezM.2Entnommen] run item replace block ~ ~ ~ container.1 with minecraft:air
execute if entity @s[tag=EtiWeRezM.2Entnommen] run item replace block ~ ~ ~ container.2 with minecraft:air
execute if entity @s[tag=EtiWeRezM.2Entnommen] run item replace block ~ ~ ~ container.3 with minecraft:air
execute if entity @s[tag=EtiWeRezM.2Entnommen] run item replace block ~ ~ ~ container.10 with minecraft:air
execute if entity @s[tag=EtiWeRezM.2Entnommen] run item replace block ~ ~ ~ container.11 with minecraft:air
execute if entity @s[tag=EtiWeRezM.2Entnommen] run item replace block ~ ~ ~ container.12 with minecraft:air
execute if entity @s[tag=EtiWeRezM.2Entnommen] run item replace block ~ ~ ~ container.19 with minecraft:air
execute if entity @s[tag=EtiWeRezM.2Entnommen] run item replace block ~ ~ ~ container.20 with minecraft:air
execute if entity @s[tag=EtiWeRezM.2Entnommen] run item replace block ~ ~ ~ container.21 with minecraft:air

# Nach der Entnahme erklingt ein Amboss-Geräusch.
execute if entity @s[tag=EtiWeRezM.2Entnommen] run playsound minecraft:block.anvil.use master @a[distance=..5] ~ ~ ~ 1 1 0.1

# Die Etiketten werden wieder entfernt, damit sie nur im Prozess vorhanden sind.
tag @s[tag=EtiWeRezM.2Rezept,scores={PZWeRezM.2Rezept=0}] remove EtiWeRezM.2Rezept
tag @s[tag=EtiWeRezM.2Entnommen,tag=EtiWeRezM.2Rezept] remove EtiWeRezM.2Rezept
tag @s[tag=EtiWeRezM.2Entnommen] remove EtiWeRezM.2Entnommen
