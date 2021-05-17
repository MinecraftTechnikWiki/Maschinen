# Wenn der Ausgabe-Slot belegt ist, wird ein Etikett vergeben.
execute if data block ~ ~ ~ Items[{Slot:5b}] run tag @s add EtiOfRezM.2Belegt

# Der Wert der Variable wird auf eins gesetzt und nur wenn das Material (Nummer 1 = Eisentür) ist, wird der Wert auf zwei geändert.
scoreboard players set VarOfRezM.2NeuerStapel PZOfRezM.2Dau 1
execute if entity @s[tag=EtiOfRezM.2Belegt,scores={PZOfRezM.2Mat=1}] run scoreboard players set VarOfRezM.2NeuerStapel PZOfRezM.2Dau 2

# Die Stapel-Anzahl aus dem Ausgabe-Slot wird ausgelesen und in eine Variable gespeichert. Anschließend wird dieser Wert um die Anzahl der neu dazukommenden Gegenstände erhöht und wieder zurück in den Ausgabe-Slot gespeichert.
execute store result score VarOfRezM.2Stapel PZOfRezM.2Dau run data get block ~ ~ ~ Items[{Slot:5b}].Count
execute store result block ~ ~ ~ Items[{Slot:5b}].Count byte 1 run scoreboard players operation VarOfRezM.2Stapel PZOfRezM.2Dau += VarOfRezM.2NeuerStapel PZOfRezM.2Dau

# Wenn der Ausgabe-Slot belegt ist, wird der Wert der Variable auf eins gesetzt, ansonsten auf null.
execute store success score VarOfRezM.2Erfahrung PZOfRezM.2Dau if entity @s[tag=EtiOfRezM.2Belegt]

# Wenn der Ausgabe-Slot noch nicht belegt ist, wird der Ausgabe-Slot abhängig vom erhitzten Material belegt.
execute if entity @s[tag=!EtiOfRezM.2Belegt,scores={PZOfRezM.2Mat=1}] if score VarOfRezM.2Erfahrung PZOfRezM.2Dau matches 0 store success score VarOfRezM.2Erfahrung PZOfRezM.2Dau run data modify block ~ ~ ~ Items append value {Slot:5b,id:"minecraft:iron_trapdoor",Count:2b}
execute if entity @s[tag=!EtiOfRezM.2Belegt,scores={PZOfRezM.2Mat=2}] if score VarOfRezM.2Erfahrung PZOfRezM.2Dau matches 0 store success score VarOfRezM.2Erfahrung PZOfRezM.2Dau run data modify block ~ ~ ~ Items append value {Slot:5b,id:"minecraft:blackstone",Count:1b}
execute if entity @s[tag=!EtiOfRezM.2Belegt,scores={PZOfRezM.2Mat=3}] if score VarOfRezM.2Erfahrung PZOfRezM.2Dau matches 0 store success score VarOfRezM.2Erfahrung PZOfRezM.2Dau run data modify block ~ ~ ~ Items append value {Slot:5b,id:"minecraft:ancient_debris",Count:1b}

# Falls der Wert der Variable bei eins liegt, wird Erfahrung erzeugt und ein Geräusch erklingt.
execute if score VarOfRezM.2Erfahrung PZOfRezM.2Dau matches 1 run summon minecraft:experience_orb ~ ~ ~ {Value:1}
execute if score VarOfRezM.2Erfahrung PZOfRezM.2Dau matches 1 run playsound minecraft:block.lava.pop master @a[distance=..15] ~ ~ ~ 1 1 0.1

# Das Etikett wird wieder entfernt.
tag @s[tag=EtiOfRezM.2Belegt] remove EtiOfRezM.2Belegt

# Die Variable für neue Stapel wird wiederverwendet und auf eins gesetzt. Wenn es sich um Diamantblöcke handelt (Nummer 3), dann wird die Variable auf den Wert zwei gesetzt.
scoreboard players set VarOfRezM.2NeuerStapel PZOfRezM.2Dau 1
execute if entity @s[scores={PZOfRezM.2Mat=3}] run scoreboard players set VarOfRezM.2NeuerStapel PZOfRezM.2Dau 2

# Damit die Gegenstände im oberen Slot bei einem erfolgreichen Erhitzungsvorgangs veringert werden, wird die Stapel-Anzahl ausgelesen und um den vorher eingestellten Wert verringert und zurück in die Stapel-Anzahl gespeichert.
execute store result score VarOfRezM.2Stapel PZOfRezM.2Dau run data get block ~ ~ ~ Items[{Slot:0b}].Count
execute store result block ~ ~ ~ Items[{Slot:0b}].Count byte 1 run scoreboard players operation VarOfRezM.2Stapel PZOfRezM.2Dau -= VarOfRezM.2NeuerStapel PZOfRezM.2Dau
