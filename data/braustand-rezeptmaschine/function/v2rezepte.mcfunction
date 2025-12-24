# Der Trank aus dem ersten Trank-Slot wird in den Datenspeicher kopiert und auf diesen wird die Tränke-Funktion angesetzt.
scoreboard players set VarBrRezM.2Brauen PZBrRezM.2Zut 0
execute if score VarBrRezM.2Trank1 PZBrRezM.2Fort matches 1 run data modify storage braustand-rezeptmaschine:v2daten "EigBrRezM.2Trank" set from block ~ ~ ~ Items[{Slot:6b}]
execute if score VarBrRezM.2Trank1 PZBrRezM.2Fort matches 1 run function braustand-rezeptmaschine:v2traenke
execute if score VarBrRezM.2Trank1 PZBrRezM.2Fort matches 1 run data modify block ~ ~ ~ Items[{Slot:6b}] set from storage braustand-rezeptmaschine:v2daten "EigBrRezM.2Trank"
execute if score VarBrRezM.2Brauen PZBrRezM.2Zut matches 1 run tag @s add EtiBrRezM.2Trank1

# Der Trank aus dem zweiten Trank-Slot wird in den Datenspeicher kopiert und auf diesen wird die Tränke-Funktion angesetzt.
scoreboard players set VarBrRezM.2Brauen PZBrRezM.2Zut 0
execute if score VarBrRezM.2Trank2 PZBrRezM.2Fort matches 1 run data modify storage braustand-rezeptmaschine:v2daten "EigBrRezM.2Trank" set from block ~ ~ ~ Items[{Slot:7b}]
execute if score VarBrRezM.2Trank2 PZBrRezM.2Fort matches 1 run function braustand-rezeptmaschine:v2traenke
execute if score VarBrRezM.2Trank2 PZBrRezM.2Fort matches 1 run data modify block ~ ~ ~ Items[{Slot:7b}] set from storage braustand-rezeptmaschine:v2daten "EigBrRezM.2Trank"
execute if score VarBrRezM.2Brauen PZBrRezM.2Zut matches 1 run tag @s add EtiBrRezM.2Trank2

# Der Trank aus dem dritten Trank-Slot wird in den Datenspeicher kopiert und auf diesen wird die Tränke-Funktion angesetzt.
scoreboard players set VarBrRezM.2Brauen PZBrRezM.2Zut 0
execute if score VarBrRezM.2Trank3 PZBrRezM.2Fort matches 1 run data modify storage braustand-rezeptmaschine:v2daten "EigBrRezM.2Trank" set from block ~ ~ ~ Items[{Slot:8b}]
execute if score VarBrRezM.2Trank3 PZBrRezM.2Fort matches 1 run function braustand-rezeptmaschine:v2traenke
execute if score VarBrRezM.2Trank3 PZBrRezM.2Fort matches 1 run data modify block ~ ~ ~ Items[{Slot:8b}] set from storage braustand-rezeptmaschine:v2daten "EigBrRezM.2Trank"
execute if score VarBrRezM.2Brauen PZBrRezM.2Zut matches 1 run tag @s add EtiBrRezM.2Trank3

# Die Anzahl der Brauzutat wird ausgelesen und um eins verringert und zurückgespeichert.
execute store result score VarBrRezM.2Stapel PZBrRezM.2Dau run data get block ~ ~ ~ Items[{Slot:2b}].count
execute store result block ~ ~ ~ Items[{Slot:2b}].count byte 1 run scoreboard players remove VarBrRezM.2Stapel PZBrRezM.2Dau 1
