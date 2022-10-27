# Die ID des ersten Gegenstands vom Automaten wird in den Datenspeicher kopiert.
data modify storage tauschmaschine:v1daten "EigTausM.1Handel" set from entity @e[type=minecraft:armor_stand,tag=EtiTausM.1Automat,sort=nearest,limit=1] HandItems[0].id

# Die Anzahl des ersten Gegenstands wird in die Preis-Variable gespeichert.
execute store result score VarTausM.1Preis PZTausM.1Ausl run data get entity @e[type=minecraft:armor_stand,tag=EtiTausM.1Automat,sort=nearest,limit=1] HandItems[0].Count

# Die ID vom Spieler gehaltenen Gegenstand wird in den Datenspeicher kopiert und das Ergebnis davon in eine Variable. Nur wenn es der gleiche Gegenstand war, war das Kopieren ein Fehlschlag.
execute store success score VarTausM.1Ungleich PZTausM.1Ausl run data modify storage tauschmaschine:v1daten "EigTausM.1Handel" set from entity @s SelectedItem.id

# Die Stapel-Größe des in der Hand gehaltenen Gegenstandes wird in eine Variable gespeichert.
execute store result score VarTausM.1Stapel PZTausM.1Ausl run data get entity @s SelectedItem.Count

# Nur wenn der Spieler den gleichen Gegenstand wie im Angebot hält und auch die Stapel-Größe passt, wird die Handels-Variable auf eins gesetzt.
scoreboard players set VarTausM.1Handel PZTausM.1Ausl 0
execute if score VarTausM.1Ungleich PZTausM.1Ausl matches 0 if score VarTausM.1Stapel PZTausM.1Ausl >= VarTausM.1Preis PZTausM.1Ausl run scoreboard players set VarTausM.1Handel PZTausM.1Ausl 1

# Wenn der Spieler den Handel nicht durchführen kann, wird ihm eine Fehlermeldung ausgegeben.
execute if score VarTausM.1Handel PZTausM.1Ausl matches 0 run title @s actionbar ["",{"entity":"@s","nbt":"SelectedItem.id","color":"dark_purple","bold":true},{"text":" konnte nicht getauscht werden!","color":"red","bold":true}]

# Wenn er den Handel erfolgreich durchführen kann, wird ihm das mitgeteilt.
execute if score VarTausM.1Handel PZTausM.1Ausl matches 1 as @e[type=minecraft:armor_stand,tag=EtiTausM.1Automat,sort=nearest,limit=1] run title @p[distance=..3,scores={PZTausM.1Ausl=2}] actionbar ["",{"entity":"@s","nbt":"HandItems[0].id","color":"dark_purple","bold":true},{"text":" getauscht gegen ","bold":true},{"entity":"@s","nbt":"HandItems[1].id","color":"dark_purple","bold":true}]

# Der Preis wird vom aktuellen Stapel abgezogen. Anschließend wird durch einen Modifizierer die neue Stapel-Größe im Hand-Slot übertragen.
scoreboard players operation VarTausM.1Stapel PZTausM.1Ausl -= VarTausM.1Preis PZTausM.1Ausl
execute if score VarTausM.1Handel PZTausM.1Ausl matches 1 run item modify entity @s weapon.mainhand tauschmaschine:v1stapel

# Der Gegenstand, den der Spieler im Tausch erhält, wird zuerst als Drop an der Spieler-Position erzeugt, sodass er aber noch nicht aufgehoben werden kann.
execute if score VarTausM.1Handel PZTausM.1Ausl matches 1 at @s run summon minecraft:item ~ ~ ~ {PickupDelay:32767s,Item:{id:"minecraft:stone",Count:1b},Tags:["EtiTausM.1Alle","EtiTausM.1Ware"]}

# Danach werden die Daten des Gegenstands in den Drop übertragen.
execute if score VarTausM.1Handel PZTausM.1Ausl matches 1 run data modify entity @e[type=minecraft:item,tag=EtiTausM.1Ware,sort=nearest,limit=1] Item set from entity @e[type=minecraft:armor_stand,tag=EtiTausM.1Automat,sort=nearest,limit=1] HandItems[1]

# Als letztes wird die Aufhebezeit des Drops auf null gesetzt.
execute store success score @s PZTausM.1Ausl run data modify entity @e[type=minecraft:item,tag=EtiTausM.1Ware,sort=nearest,limit=1] PickupDelay set value 0
