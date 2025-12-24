# Damit der Braustand zum Schnellbrauer wird, müssen sich in den drei Trank-Slots jeweils ein Feuerresistenz-Wurftrank befinden und Lohenpulver und Schwarzpulver in ihren jeweiligen Slots. Dann erhält der Rahmen ein Etikett zur Markierung.
execute if data block ~ ~ ~ {Items:[{Slot:0b,id:"minecraft:splash_potion",components:{"minecraft:potion_contents":{potion:"minecraft:fire_resistance"} } },{Slot:1b,id:"minecraft:splash_potion",components:{"minecraft:potion_contents":{potion:"minecraft:fire_resistance"} } },{Slot:2b,id:"minecraft:splash_potion",components:{"minecraft:potion_contents":{potion:"minecraft:fire_resistance"} } },{Slot:3b,id:"minecraft:gunpowder"},{Slot:4b,id:"minecraft:blaze_powder"}]} run tag @s add EtiBrRezM.1Rezept

# Die Anzahl des Lohenpulvers und die des Schwarzpulvers wird ausgelesen und in separate Variablen gespeichert. Anschließend wird das Inventar des Braustandes gelöscht und in den Lohenpulver-Slot wird eine Feuerkugel gelegt.
execute if entity @s[tag=EtiBrRezM.1Rezept] store result score VarBrRezM.1Lohenpulver PZBrRezM.1Fort run data get block ~ ~ ~ Items[{Slot:4b}].count
execute if entity @s[tag=EtiBrRezM.1Rezept] store result score VarBrRezM.1Schwarzpulver PZBrRezM.1Fort run data get block ~ ~ ~ Items[{Slot:3b}].count
execute if entity @s[tag=EtiBrRezM.1Rezept] run data remove block ~ ~ ~ Items
execute if entity @s[tag=EtiBrRezM.1Rezept] run data modify block ~ ~ ~ Items prepend value {Slot:4b,id:"minecraft:fire_charge",count:1}

# Die beiden ausgelesenen Variablen werden zusammen addiert. Die Summe davon bestimmt die Anzahl der Feuerkugeln. Es werden maximal 127 Einheiten als Stapel akzeptiert, deshalb wird beim Übertragen der Summe eins vorher noch abgezogen. Anschließend werden drei Glasflaschen erzeugt und ein Geräusch abgespielt.
execute if entity @s[tag=EtiBrRezM.1Rezept] run scoreboard players operation VarBrRezM.1Lohenpulver PZBrRezM.1Fort += VarBrRezM.1Schwarzpulver PZBrRezM.1Fort
execute if entity @s[tag=EtiBrRezM.1Rezept] store result block ~ ~ ~ Items[{Slot:4b}].count byte 1 run scoreboard players remove VarBrRezM.1Lohenpulver PZBrRezM.1Fort 1
execute if entity @s[tag=EtiBrRezM.1Rezept] run summon minecraft:item ~ ~1 ~ {Item:{id:"minecraft:glass_bottle",count:3},Motion:[0.0d,0.3d,0.0d]}
execute if entity @s[tag=EtiBrRezM.1Rezept] run playsound minecraft:entity.wither.spawn master @a[distance=..15] ~ ~ ~ 1 1 0.1

# Damit ist der Vorgang abgeschlossen und das Etikett wird entfernt.
tag @s[tag=EtiBrRezM.1Rezept] remove EtiBrRezM.1Rezept

# Solange mindestens eine Feuerkugel im Lohenpulver-Slot liegt, erhält der Rahmen ein Etikett.
execute if data block ~ ~ ~ {Items:[{Slot:4b,id:"minecraft:fire_charge"}]} run tag @s add EtiBrRezM.1Feuerkugel

# Wenn der Rahmen eine Feuerkugel oder auch den Schnellbrauer-Modus hast, wird der Brennstoff ausgelesen und in seinen Punktestand gespeichert.
execute unless entity @s[tag=!EtiBrRezM.1Feuerkugel,tag=!EtiBrRezM.1Schnellbrauen] store result score @s PZBrRezM.1Fort run data get block ~ ~ ~ Fuel

# Wenn der Braustand keine Feuerkugel mehr besitzt und sein Brennstoff auf null gesunken ist, wird das Etikett fürs Schnellbrauen entzogen.
tag @s[tag=!EtiBrRezM.1Feuerkugel,tag=EtiBrRezM.1Schnellbrauen,scores={PZBrRezM.1Fort=..0}] remove EtiBrRezM.1Schnellbrauen

# Wenn der Braustand mindestens eine Feuerkugel besitzt und sein Brennstoff bei null angekommen ist und einer der drei Trank-Slots belegt ist, wird das Etikett vergeben.
execute if entity @s[tag=EtiBrRezM.1Feuerkugel,scores={PZBrRezM.1Fort=..0}] if data block ~ ~ ~ Items[{Slot:0b}] run tag @s add EtiBrRezM.1Stapel
execute if entity @s[tag=EtiBrRezM.1Feuerkugel,tag=!EtiBrRezM.1Stapel,scores={PZBrRezM.1Fort=..0}] if data block ~ ~ ~ Items[{Slot:1b}] run tag @s add EtiBrRezM.1Stapel
execute if entity @s[tag=EtiBrRezM.1Feuerkugel,tag=!EtiBrRezM.1Stapel,scores={PZBrRezM.1Fort=..0}] if data block ~ ~ ~ Items[{Slot:2b}] run tag @s add EtiBrRezM.1Stapel

# Wenn das Etikett vorhanden ist, wird der Brennstoff wieder aufgefüllt und die Anzahl der Feuerkugeln um eins reduziert.
execute if entity @s[tag=EtiBrRezM.1Stapel] run data merge block ~ ~ ~ {Fuel:20b}
execute store result score @s[tag=EtiBrRezM.1Stapel] PZBrRezM.1Fort run data get block ~ ~ ~ Items[{Slot:4b}].count
execute if entity @s[tag=EtiBrRezM.1Stapel] store result block ~ ~ ~ Items[{Slot:4b}].count byte 1 run scoreboard players remove @s PZBrRezM.1Fort 1

# Wenn der Brennstoff mindestens bei eins liegt, wird das Etikett fürs Schnellbrauen vergeben.
tag @s[tag=!EtiBrRezM.1Schnellbrauen,scores={PZBrRezM.1Fort=1..}] add EtiBrRezM.1Schnellbrauen

# Die Etiketten werden wieder entfernt.
tag @s[tag=EtiBrRezM.1Stapel] remove EtiBrRezM.1Stapel
tag @s[tag=EtiBrRezM.1Feuerkugel] remove EtiBrRezM.1Feuerkugel

# Wenn der Braustand im Schnellbrauer-Modus ist, wird die Brauzeit ausgelesen und in den Rahmen gepseichert. Dann wird sie um 21 verringert.
execute store result score @s[tag=EtiBrRezM.1Schnellbrauen] PZBrRezM.1Fort run data get block ~ ~ ~ BrewTime
execute if entity @s[tag=EtiBrRezM.1Schnellbrauen,scores={PZBrRezM.1Fort=20..}] store result block ~ ~ ~ BrewTime short 1 run scoreboard players remove @s PZBrRezM.1Fort 21

# Wenn die Brauzeit zwischen 21 und 42 liegt, werden Rauch- und Flammen-Partikel erzeugt.
execute if entity @s[tag=EtiBrRezM.1Schnellbrauen,scores={PZBrRezM.1Fort=21..42}] run particle minecraft:smoke ~ ~1 ~ 0 0 0 0.01 10 force @a[distance=..15]
execute if entity @s[tag=EtiBrRezM.1Schnellbrauen,scores={PZBrRezM.1Fort=21..42}] run particle minecraft:flame ~ ~1 ~ 0 0 0 0.01 10 force @a[distance=..15]
