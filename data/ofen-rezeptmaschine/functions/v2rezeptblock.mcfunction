# Solange noch eine Brenndauer vorhanden ist, wird sie um eins reduziert.
scoreboard players remove @s[scores={PZOfRezM.2Dau=1..}] PZOfRezM.2Dau 1

# Die Erhitzungsdauer wird in zwei Variablen gespeichert, damit man diese Variablen ändern kann, ohne die originalen Werte zu ändern.
execute store result score VarOfRezM.2Ton PZOfRezM.2Dau run scoreboard players operation VarOfRezM.2Dauer PZOfRezM.2Dau = @s PZOfRezM.2Dau

# Die erste der beiden Variablen wird durch 20 geteilt und anschließend in die rote Glasscheiben-Anzahl gespeichert.
scoreboard players operation VarOfRezM.2Dauer PZOfRezM.2Dau /= KonstOfRezM.2ZWANZIG PZOfRezM.2Fort
execute store result block ~ ~ ~ Items[{Slot:3b}].count byte 1 run scoreboard players add VarOfRezM.2Dauer PZOfRezM.2Dau 1

# Damit ein Ofen-Geräusch immer mal wieder entsteht, wenn der Ofen erhitzt, wird die zweite Variable mit modulus geteilt und übrig bleibt der Rest einer Division und immer wenn der Rest bei genau eins liegt, wird ein Ofen-Geräusch abgespielt.
scoreboard players operation VarOfRezM.2Ton PZOfRezM.2Dau %= KonstOfRezM.2ZWANZIG PZOfRezM.2Fort
execute if score VarOfRezM.2Ton PZOfRezM.2Dau matches 1 run playsound minecraft:block.furnace.fire_crackle master @a[distance=..15] ~ ~ ~ 1 1 0.1

# Wenn die Brenndauer bei null liegt und sich im oberen wie auch unteren Slot jeweils ein Gegenstand aufhält, wird die Brennstoff-Funktion aufgerufen.
execute if entity @s[scores={PZOfRezM.2Dau=..0}] if data block ~ ~ ~ {Items:[{Slot:0b},{Slot:6b}]} run function ofen-rezeptmaschine:v2brennstoff

# Wenn die Brenndauer bei null liegt, wird auch der Erhitzungsfortschritt auf null gesetzt.
scoreboard players set @s[scores={PZOfRezM.2Dau=..0}] PZOfRezM.2Fort 0

# Solange die Brenndauer nicht bei null liegt, wird der Erhitzungsfortschritt um eins erhöht, bis er 200 erreicht.
scoreboard players add @s[scores={PZOfRezM.2Dau=1..,PZOfRezM.2Fort=..200}] PZOfRezM.2Fort 1

# Der Erhitzungsfortschritt wird vom Rahmen in eine Variable gespeichert, um nicht den originalen Wert zu ändern. Der Wert der Variable wird durch 20 geteilt und anschließend wird der Wert der Variable um eins erhöht und dieser Wert wird anschließend in die grüne Glascheiben-Anzahl gespeichert.
scoreboard players operation VarOfRezM.2Fortschritt PZOfRezM.2Fort = @s PZOfRezM.2Fort
scoreboard players operation VarOfRezM.2Fortschritt PZOfRezM.2Fort /= KonstOfRezM.2ZWANZIG PZOfRezM.2Fort
execute store result block ~ ~ ~ Items[{Slot:4b}].count byte 1 run scoreboard players add VarOfRezM.2Fortschritt PZOfRezM.2Fort 1

# Wenn der Erhitzungsfortschritt bei 200 liegt und auch ein Material im oberen Slot liegt, wird die Rezepte-Funktion aufgerufen. Danach wird der Wert wieder auf null gesetzt.
execute if entity @s[scores={PZOfRezM.2Fort=200..}] if data block ~ ~ ~ Items[{Slot:0b}] run function ofen-rezeptmaschine:v2rezepte
scoreboard players set @s[scores={PZOfRezM.2Fort=200..}] PZOfRezM.2Fort 0
