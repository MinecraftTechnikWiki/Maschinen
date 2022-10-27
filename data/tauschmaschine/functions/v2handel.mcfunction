# Zuerst wird das Angebot nochmal vom Markierer in die Güterlore kopiert.
data modify entity @s Items append from entity @e[distance=..2,type=minecraft:marker,tag=EtiTausM.2Handel,sort=nearest,limit=1] data."EigTausM.2Handel"[0][]

# Anschließend wird der Tauschgegenstand in einen Datenspeicher kopiert.
data modify storage tauschmaschine:v2daten "EigTausM.2Handel" set from entity @s Items[{Slot:11b}].id

# Die Stapel-Größe wird ebenfalls in eine Variable kopiert.
execute store result score VarTausM.2Preis PZTausM.2Wert run data get entity @s Items[{Slot:11b}].Count

# Nur wenn die beiden Gegenstände identisch sind, wird die Variable den Wert null besitzen, ansonsten eins.
execute store success score VarTausM.2Ungleich PZTausM.2Wert run data modify storage tauschmaschine:v2daten "EigTausM.2Handel" set from entity @p[distance=..3] SelectedItem.id

# Die Stapel-Größe die der Spieler in der Hand hält wird ausgelesen und in eine weitere Variable kopiert.
execute store result score VarTausM.2Stapel PZTausM.2Wert run data get entity @p[distance=..3] SelectedItem.Count

# Die Handels-Variable wird auf null gesetzt und nur wenn der zu tauschende Gegenstand identisch ist und dessen Stapel-Größe mindestens so viel ist wie vorgegeben, wird die Handels-Variable auf eins gesetzt.
scoreboard players set VarTausM.2Handel PZTausM.2Wert 0
execute if score VarTausM.2Ungleich PZTausM.2Wert matches 0 if score VarTausM.2Stapel PZTausM.2Wert >= VarTausM.2Preis PZTausM.2Wert run scoreboard players set VarTausM.2Handel PZTausM.2Wert 1

# Wenn der Handel nicht durchgeführt werden kann, wird eine Fehlermeldung ausgegeben.
execute if score VarTausM.2Handel PZTausM.2Wert matches 0 as @p[distance=..3] run tellraw @s ["Tauschmaschine.2:\n",{"entity":"@s","nbt":"SelectedItem.id","color":"dark_purple","bold":true},{"text":" konnte nicht getauscht werden!","color":"red","bold":true}]

# Wenn der Handel durchgeführt werden kann, wird dem Spieler angezeigt, welche Waren er getuscht hat.
execute if score VarTausM.2Handel PZTausM.2Wert matches 1 run tellraw @p[distance=..3] ["Tauschmaschine.2:\n",{"entity":"@s","nbt":"Items[{Slot:11b}].id","color":"dark_purple","bold":true},{"text":" getauscht gegen ","bold":true},{"entity":"@s","nbt":"Items[{Slot:15b}].id","color":"dark_purple","bold":true}]

# Von dem aktuellen Stapel wird der Preis abgezogen und anschließend wird mit dem Modifizierer die Stapel-Größe im Spieler-Inventar angepasst.
scoreboard players operation VarTausM.2Stapel PZTausM.2Wert -= VarTausM.2Preis PZTausM.2Wert
execute if score VarTausM.2Handel PZTausM.2Wert matches 1 run item modify entity @p[distance=..3] weapon.mainhand tauschmaschine:v2stapel

# Wenn der Handel erfolgreich ist, wird dem Spieler eine Gegenstand vor die Füße gelegt, der noch nicht aufgehoben werden kann.
execute if score VarTausM.2Handel PZTausM.2Wert matches 1 at @p[distance=..3] run summon minecraft:item ~ ~ ~ {PickupDelay:32767s,Item:{id:"minecraft:stone",Count:1b},Tags:["EtiTausM.2Alle","EtiTausM.2Ware"]}

# Anschließend werden die Daten des Gegenstands in den Drop kopiert.
execute if score VarTausM.2Handel PZTausM.2Wert matches 1 run data modify entity @e[type=minecraft:item,tag=EtiTausM.2Ware,sort=nearest,limit=1] Item set from entity @s Items[{Slot:15b}]

# Damit der Spieler nun den Drop aufheben kann, wird die Aufhebezeit auf null gesetzt.
execute store success score @s PZTausM.2Wert run data modify entity @e[type=minecraft:item,tag=EtiTausM.2Ware,sort=nearest,limit=1] PickupDelay set value 0
