# Falls eine Feuerkugel bereits im unteren Slot liegt, erhält der Rahmen ein entsprechendes Etikett.
execute if data block ~ ~ ~ {Items:[{Slot:1b,id:"minecraft:fire_charge"}]} run tag @s add EtiOfRezM.1Feuerkugel

# Um den Ofen zu aktivieren, muss im oberen Slot ein Stapel Feuerkugeln liegen und im unteren ein Lavaeimer, dann bekommt der Rahmen das Etikett.
execute if entity @s[tag=!EtiOfRezM.1Feuerkugel] if data block ~ ~ ~ {Items:[{Slot:0b,id:"minecraft:fire_charge"},{Slot:1b,id:"minecraft:lava_bucket"}]} run tag @s add EtiOfRezM.1Rezept

# Mit Etikett wird der Ofen so präpariert, dass die Feuerkugeln in den unteren Slot gelegt werden.
execute if entity @s[tag=EtiOfRezM.1Rezept] run data modify block ~ ~ ~ Items[{Slot:1b}] set value {Slot:1b,id:"minecraft:fire_charge",count:1}
execute if entity @s[tag=EtiOfRezM.1Rezept] run data modify block ~ ~ ~ Items[{Slot:1b}].count set from block ~ ~ ~ Items[{Slot:0b}].count
execute if entity @s[tag=EtiOfRezM.1Rezept] run data remove block ~ ~ ~ Items[{Slot:0b}]

# Da der Lavaeimer ersetzt wurde, wird der leere Eimer als Drop erzeugt und es ertönt ein Geräusch.
execute if entity @s[tag=EtiOfRezM.1Rezept] run summon minecraft:item ~ ~1 ~ {Item:{id:"minecraft:bucket",count:1},Motion:[0.0d,0.3d,0.0d]}
execute if entity @s[tag=EtiOfRezM.1Rezept] run playsound minecraft:entity.wither.spawn master @a[distance=..15] ~ ~ ~ 1 1 0.1

# Danach wird das Etikett wieder entfernt.
tag @s[tag=EtiOfRezM.1Rezept] remove EtiOfRezM.1Rezept

# Falls noch keine Feuerkugel im unteren Slot liegt und er noch nicht in den Schnellheizmodus gelangt ist, wird seine Brennzeit ausgelesen.
execute unless entity @s[tag=!EtiOfRezM.1Feuerkugel,tag=!EtiOfRezM.1Schnellheizen] store result score @s PZOfRezM.1Fort run data get block ~ ~ ~ lit_time_remaining

# Falls der Ofen keine Feuerkugel mehr besitzt aber noch im Schnellheizen ist und keine Brennzeit mehr besitzt, wird ihm das Etikett entfernt.
tag @s[tag=!EtiOfRezM.1Feuerkugel,tag=EtiOfRezM.1Schnellheizen,scores={PZOfRezM.1Fort=..0}] remove EtiOfRezM.1Schnellheizen

# Falls sich eine Feuerkugel im unteren Slot befindet und seine Brennzeit null erreicht hat, wird geprüft ob sich irgend ein Gegenstand im oberen Slot befindet. Falls ja, wird ein Etikett für den weiteren Verlauf gegeben.
execute if entity @s[tag=EtiOfRezM.1Feuerkugel,scores={PZOfRezM.1Fort=..0}] if data block ~ ~ ~ Items[{Slot:0b}] run tag @s add EtiOfRezM.1Stapel

# Wenn sich ein Stapel im Ofen befindet, wird die Brennzeit wieder auf das Maximum gestellt und die Stapelzahl wird um eins reduziert.
execute if entity @s[tag=EtiOfRezM.1Stapel] run data merge block ~ ~ ~ {lit_time_remaining:1000s}
execute store result score @s[tag=EtiOfRezM.1Stapel] PZOfRezM.1Fort run data get block ~ ~ ~ Items[{Slot:1b}].count
execute if entity @s[tag=EtiOfRezM.1Stapel] store result block ~ ~ ~ Items[{Slot:1b}].count byte 1 run scoreboard players remove @s PZOfRezM.1Fort 1

# Wenn ein Gegenstand im oberen Slot liegt und noch nicht das Etikett fürs Schnellheizen vergeben wurde, wird es gesetzt.
tag @s[tag=EtiOfRezM.1Stapel,tag=!EtiOfRezM.1Schnellheizen] add EtiOfRezM.1Schnellheizen

# Die beiden Etikette werden jeden Tick neu vergeben, weswegen sie auch wieder gelöscht werden müssen.
tag @s[tag=EtiOfRezM.1Stapel] remove EtiOfRezM.1Stapel
tag @s[tag=EtiOfRezM.1Feuerkugel] remove EtiOfRezM.1Feuerkugel

# Wenn der Ofen schnellheizen soll, wird die Brenndauer ausgelesen und um 21 erhöht.
execute store result score @s[tag=EtiOfRezM.1Schnellheizen] PZOfRezM.1Fort run data get block ~ ~ ~ cooking_time_spent
execute if entity @s[tag=EtiOfRezM.1Schnellheizen,scores={PZOfRezM.1Fort=..180}] store result block ~ ~ ~ cooking_time_spent short 1 run scoreboard players add @s PZOfRezM.1Fort 21

# Wenn die Brenndauer Werte zwischen und einschließlich von 168 und 179 erreicht, werden Rauchpartikel und Geräusche erzeugt.
execute if entity @s[tag=EtiOfRezM.1Schnellheizen,scores={PZOfRezM.1Fort=168..179}] run particle minecraft:smoke ~ ~1 ~ 0 0 0 0.01 10 force @a[distance=..15]
execute if entity @s[tag=EtiOfRezM.1Schnellheizen,scores={PZOfRezM.1Fort=168..179}] run particle minecraft:flame ~ ~1 ~ 0 0 0 0.01 10 force @a[distance=..15]
execute if entity @s[tag=EtiOfRezM.1Schnellheizen,scores={PZOfRezM.1Fort=168..179}] run playsound minecraft:block.furnace.fire_crackle master @a[distance=..15] ~ ~ ~ 1 1 0.1
