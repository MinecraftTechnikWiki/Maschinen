# Der Wert der Variable wird erstmal auf null gesetzt, bevor er auf einen neuen Wert gesetzt wird.
scoreboard players set VarOfRezM.2Brennstoff PZOfRezM.2Dau 0

# Wenn Kohle in den Spender-Ofen gelegt wurde, wird die Brenndauer auf 140 gesetzt. Beim Kohleblock auf 1280.
execute if data block ~ ~ ~ {Items:[{Slot:6b,id:"minecraft:coal"}]} store success score VarOfRezM.2Brennstoff PZOfRezM.2Dau run scoreboard players add @s PZOfRezM.2Dau 140
execute if data block ~ ~ ~ {Items:[{Slot:6b,id:"minecraft:coal_block"}]} if score VarOfRezM.2Brennstoff PZOfRezM.2Dau matches 0 store success score VarOfRezM.2Brennstoff PZOfRezM.2Dau run scoreboard players add @s PZOfRezM.2Dau 1280

# wurde ein Lavaeimer hineingelegt, wird die Brenndauer auf 1280 gesetzt und der Lavaeimer wird durch einen leeren Eimer ersetzt.
execute if data block ~ ~ ~ {Items:[{Slot:6b,id:"minecraft:lava_bucket"}]} if score VarOfRezM.2Brennstoff PZOfRezM.2Dau matches 0 store success score VarOfRezM.2Brennstoff PZOfRezM.2Dau run tag @s add EtiOfRezM.2Eimer
scoreboard players add @s[tag=EtiOfRezM.2Eimer] PZOfRezM.2Dau 1280
#execute if entity @s[tag=EtiOfRezM.2Eimer] run scoreboard players add VarOfRezM.2Stapel PZOfRezM.2Dau 1
execute if entity @s[tag=EtiOfRezM.2Eimer] run data modify block ~ ~ ~ Items[{Slot:6b}] set value {Slot:6b,id:"minecraft:bucket",Count:2b}
tag @s[tag=EtiOfRezM.2Eimer] remove EtiOfRezM.2Eimer

# Wenn ein Brennstoff gefunden wurde, wird die aktuelle Stapel-Anzahl des Brennmaterials ausgelesen und um eins verringert.
execute if score VarOfRezM.2Brennstoff PZOfRezM.2Dau matches 1 store result score VarOfRezM.2Stapel PZOfRezM.2Dau run data get block ~ ~ ~ Items[{Slot:6b}].Count
execute if score VarOfRezM.2Brennstoff PZOfRezM.2Dau matches 1 if data block ~ ~ ~ Items[{Slot:0b}] store result block ~ ~ ~ Items[{Slot:6b}].Count byte 1 run scoreboard players remove VarOfRezM.2Stapel PZOfRezM.2Dau 1
