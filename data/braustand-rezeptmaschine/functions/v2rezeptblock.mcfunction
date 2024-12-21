# Solange die Brenndauer noch größer als null ist, wird sie jeden Tick um eins verringert.
scoreboard players remove @s[scores={PZBrRezM.2Dau=1..}] PZBrRezM.2Dau 1

# Die Dauer wird in eine Variable gespeichert um diese durch 20 zu teilen. Danach wird das Ergebnis in die rote Glasscheibe als Stapelzahl gespeichert.
scoreboard players operation VarBrRezM.2Dauer PZBrRezM.2Dau = @s PZBrRezM.2Dau
scoreboard players operation VarBrRezM.2Dauer PZBrRezM.2Dau /= KonstBrRezM.2ZWANZIG PZBrRezM.2Fort
execute store result block ~ ~ ~ Items[{Slot:3b}].count byte 1 run scoreboard players add VarBrRezM.2Dauer PZBrRezM.2Dau 1

# Die anzahl der Lohenpulver wird ausgelesen und in eine Variable gespeichert. Wenn die Braudauer auf null liegt, wird die Dauer wieder maximiert und einen Lohenstaub wird abgezogen.
execute store result score VarBrRezM.2Stapel PZBrRezM.2Dau run data get block ~ ~ ~ Items[{Slot:0b,id:"minecraft:blaze_powder"}].count
execute if entity @s[scores={PZBrRezM.2Dau=..0}] if score VarBrRezM.2Traenke PZBrRezM.2Fort matches 1.. if data block ~ ~ ~ {Items:[{Slot:0b,id:"minecraft:blaze_powder"}]} run scoreboard players add @s PZBrRezM.2Dau 600
execute if entity @s[scores={PZBrRezM.2Dau=1..,PZBrRezM.2Fort=..0}] if score VarBrRezM.2Traenke PZBrRezM.2Fort matches 1.. store result block ~ ~ ~ Items[{Slot:0b,id:"minecraft:blaze_powder"}].count byte 1 run scoreboard players remove VarBrRezM.2Stapel PZBrRezM.2Dau 1

# Wenn die Dauer bei null liegt, wird auch der Fortschritt auf null gesetzt , ansonsten wird der Fortschritt um eins erhöht, bis er maximal 300 erreicht.
scoreboard players set @s[scores={PZBrRezM.2Dau=..0}] PZBrRezM.2Fort 0
scoreboard players add @s[scores={PZBrRezM.2Dau=1..,PZBrRezM.2Fort=..300}] PZBrRezM.2Fort 1

# Der Fortschritt wird in eine Variable gespeichert und dann durch 20 geteilt um anschließend um eins verringert in die grüne Glasscheibe als Stapelzahl gespeichert zu werden.
scoreboard players operation VarBrRezM.2Fortschritt PZBrRezM.2Fort = @s PZBrRezM.2Fort
scoreboard players operation VarBrRezM.2Fortschritt PZBrRezM.2Fort /= KonstBrRezM.2ZWANZIG PZBrRezM.2Fort
execute store result block ~ ~ ~ Items[{Slot:4b}].count byte 1 run scoreboard players add VarBrRezM.2Fortschritt PZBrRezM.2Fort 1

# Wenn der Fortschritt bei 300 liegt, wird die Rezepte-Funktion geladen und danach wird der Fortschritt auf null gesetzt.
execute if entity @s[scores={PZBrRezM.2Fort=300..}] if score VarBrRezM.2Traenke PZBrRezM.2Fort matches 1.. run function braustand-rezeptmaschine:v2rezepte
scoreboard players set @s[scores={PZBrRezM.2Fort=300..}] PZBrRezM.2Fort 0
