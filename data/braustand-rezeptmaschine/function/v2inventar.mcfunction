# Die zwei Trank-Variablen werden erstmal auf null gesetzt.
execute store result score VarBrRezM.2Trank2 PZBrRezM.2Fort run scoreboard players set VarBrRezM.2Trank3 PZBrRezM.2Fort 0

# Für jeden Trank-Slot wird eine Variable auf eins oder null gesetzt, wenn der Slot wirklich belegt ist und gleichzeitg wird eine Zähl-Variable verwendet, die die belegten Trankslots zählt.
execute store success score VarBrRezM.2Trank1 PZBrRezM.2Fort store success score VarBrRezM.2Traenke PZBrRezM.2Fort if data block ~ ~ ~ Items[{Slot:6b}]
execute store success score VarBrRezM.2Trank2 PZBrRezM.2Fort if data block ~ ~ ~ Items[{Slot:7b}] run scoreboard players add VarBrRezM.2Traenke PZBrRezM.2Fort 1
execute store success score VarBrRezM.2Trank3 PZBrRezM.2Fort if data block ~ ~ ~ Items[{Slot:8b}] run scoreboard players add VarBrRezM.2Traenke PZBrRezM.2Fort 1

# Wenn Etiketten für die Tränke vorhanden sind beduetet dass, dass dort fertig gebraute Tränke noch in den Trank-Slots liegen und dann wird dieser Slot von den belegten Slots wieder abgezogen, da diese Tränke nicht mehr weiter verbaut werden sollen.
execute if entity @s[tag=EtiBrRezM.2Trank1] if score VarBrRezM.2Trank1 PZBrRezM.2Fort matches 1 run scoreboard players remove VarBrRezM.2Traenke PZBrRezM.2Fort 1
execute if entity @s[tag=EtiBrRezM.2Trank2] if score VarBrRezM.2Trank2 PZBrRezM.2Fort matches 1 run scoreboard players remove VarBrRezM.2Traenke PZBrRezM.2Fort 1
execute if entity @s[tag=EtiBrRezM.2Trank3] if score VarBrRezM.2Trank3 PZBrRezM.2Fort matches 1 run scoreboard players remove VarBrRezM.2Traenke PZBrRezM.2Fort 1

# Wenn die Etiketten für die fertig gebrauten Tränke noch vorhanden sind, aber die Slots tatsächlich frei sind, werden die Etiketten entfernt.
execute if entity @s[tag=EtiBrRezM.2Trank1] if score VarBrRezM.2Trank1 PZBrRezM.2Fort matches 0 run tag @s remove EtiBrRezM.2Trank1
execute if entity @s[tag=EtiBrRezM.2Trank2] if score VarBrRezM.2Trank2 PZBrRezM.2Fort matches 0 run tag @s remove EtiBrRezM.2Trank2
execute if entity @s[tag=EtiBrRezM.2Trank3] if score VarBrRezM.2Trank3 PZBrRezM.2Fort matches 0 run tag @s remove EtiBrRezM.2Trank3

# Wenn der Slot für Brauzutaten belegt ist, wird ein entsprechendes Etikett vergeben. ebenfalls wird der Wert der Zutaten in eine Variable kopiert.
execute if data block ~ ~ ~ Items[{Slot:2b}] run tag @s add EtiBrRezM.2Zutat
scoreboard players operation VarBrRezM.2Zutat PZBrRezM.2Zut = @s PZBrRezM.2Zut

# Wenn eine Zutat vorhanden ist, wird die Zutaten-Funktion geladen.
execute if entity @s[tag=EtiBrRezM.2Zutat] run function braustand-rezeptmaschine:v2zutaten

# Wenn die Zutaten-Nummer vor einem Tick nicht mit der aktuellen übereinstimmt, wird die Tränke-Variable auf null gesetzt
execute if score VarBrRezM.2Zutat PZBrRezM.2Zut matches 1.. unless score VarBrRezM.2Zutat PZBrRezM.2Zut = @s PZBrRezM.2Zut run scoreboard players set VarBrRezM.2Traenke PZBrRezM.2Fort 0

# Wenn eine Zutat mit Nummer vorhanden ist und die Anzahl der zu brauenden Tränke mindestens bei eins liegt, wird die Rezeptblock-Funktion geladen.
execute if entity @s[tag=EtiBrRezM.2Zutat,scores={PZBrRezM.2Zut=1..}] if score VarBrRezM.2Traenke PZBrRezM.2Fort matches 1.. run function braustand-rezeptmaschine:v2rezeptblock

# Das Etikett wird entfernt.
tag @s[tag=EtiBrRezM.2Zutat] remove EtiBrRezM.2Zutat

# Wenn sich keine Tränke mehr in den Trank-Slots befinden wird auch der Brauvorgang abgebrochen, in dem der Fortschritt auf null gesetzt wird.
execute if score VarBrRezM.2Traenke PZBrRezM.2Fort matches ..0 run scoreboard players set @s PZBrRezM.2Fort 0
