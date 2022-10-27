# Nur wenn beide Slots belegt sind, wird das Etikett vergeben.
tag @s[nbt={Items:[{Slot:11b},{Slot:15b}]}] add EtiTausM.2Hinzufuegen

# Falls das Etikett nicht vorhanden ist, wird eine Fehlermeldung ausgegeben.
execute if entity @s[tag=!EtiTausM.2Hinzufuegen] run tellraw @p[distance=..3] ["Tauschmaschine.2:\n",{"text":"Angebot konnte nicht hinzugefügt werden!","color":"red","bold":true}]

# Zuerst wird in die Felderreihe ein neues Feld hinzugefügt.
execute if entity @s[tag=EtiTausM.2Hinzufuegen] run data modify entity @e[distance=..2,type=minecraft:marker,tag=EtiTausM.2Handel,sort=nearest,limit=1] data."EigTausM.2Handel" prepend value []

# Anschließend wird in das erste Feld der erste Gegenstand hinzugefügt.
execute if entity @s[tag=EtiTausM.2Hinzufuegen] run data modify entity @e[distance=..2,type=minecraft:marker,tag=EtiTausM.2Handel,sort=nearest,limit=1] data."EigTausM.2Handel"[0] append from entity @s Items[{Slot:11b}]

# Danach kommt der zweite Gegenstand und wird auch in die Felderreihe hinzugefügt.
execute if entity @s[tag=EtiTausM.2Hinzufuegen] run data modify entity @e[distance=..2,type=minecraft:marker,tag=EtiTausM.2Handel,sort=nearest,limit=1] data."EigTausM.2Handel"[0] append from entity @s Items[{Slot:15b}]

# Wenn das Angebot hinzugefügt werden konnte, wird eine Nachricht ausgegeben.
execute if entity @s[tag=EtiTausM.2Hinzufuegen] run tellraw @p[distance=..3] ["Tauschmaschine.2:\n",{"text":"Angebot hinzugefügt.","bold":true}]

# Das Etikett wird anschließend wieder entfernt.
tag @s[tag=EtiTausM.2Hinzufuegen] remove EtiTausM.2Hinzufuegen
