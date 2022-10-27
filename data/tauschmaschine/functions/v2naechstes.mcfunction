# Als erstes wird geprüft ob es überhaupt Handelsangebote gibt, nur dann wird ein Etikett vergeben.
execute if data entity @e[distance=..2,type=minecraft:marker,tag=EtiTausM.2Handel,sort=nearest,limit=1] data."EigTausM.2Handel"[0][0] run tag @s add EtiTausM.2Naechstes

# Falls es keine Handelsangebote gibt, wird eine Fehlermeldung ausgegeben.
execute if entity @s[tag=!EtiTausM.2Naechstes] run tellraw @p[distance=..3] ["Tauschmaschine.2:\n",{"text":"Es gibt keine Angebote, daher konnte nicht das nächste aufgerufen werden!","color":"red","bold":true}]

# Zuerst wird das erste Angebot nach ganz hinten kopiert, bevor anschließend das erste Angebot gelöscht wird.
execute if entity @s[tag=EtiTausM.2Naechstes] as @e[distance=..2,type=minecraft:marker,tag=EtiTausM.2Handel,sort=nearest,limit=1] run data modify entity @s data."EigTausM.2Handel" append from entity @s data."EigTausM.2Handel"[0]
execute if entity @s[tag=EtiTausM.2Naechstes] run data remove entity @e[distance=..2,type=minecraft:marker,tag=EtiTausM.2Handel,sort=nearest,limit=1] data."EigTausM.2Handel"[0]

# Das nun aktuelle Handelsangebot wird in die Güterlore kopiert.
data modify entity @s[tag=EtiTausM.2Naechstes] Items append from entity @e[distance=..2,type=minecraft:marker,tag=EtiTausM.2Handel,sort=nearest,limit=1] data."EigTausM.2Handel"[0][]

# Wenn das nächste Angebot aufgerufen werden konnte, wird eine Nachricht ausgegeben.
execute if entity @s[tag=EtiTausM.2Naechstes] run tellraw @p[distance=..3] ["Tauschmaschine.2:\n",{"text":"Nächstes Angebot.","bold":true}]

# Anschließend wird das Etikett nicht gebraucht und dementsprechend gelöscht.
tag @s[tag=EtiTausM.2Naechstes] remove EtiTausM.2Naechstes
