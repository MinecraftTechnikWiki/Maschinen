# Das Punkte-Ziel wird entfernt.
scoreboard objectives remove PZTausM.1Ausl

# Der Datenspeicher wird geleert.
data remove storage tauschmaschine:v1daten "EigTausM.1Handel"

# Der Rüstungsständer wird aus dem Inventar entfernt.
clear @a minecraft:armor_stand{EigTausM.1Alle:true}

# An der Position des Automaten wird das Schild entfernt.
execute at @e[type=minecraft:armor_stand,tag=EtiTausM.1Schild] run setblock ~ ~ ~ minecraft:air replace

# Gegenstände und die Tauschmaschinen werden entfernt.
tag @e[type=minecraft:item,nbt={Item:{tag:{EigTausM.1Alle:true} } }] add EtiTausM.1Alle
kill @e[tag=EtiTausM.1Alle]
