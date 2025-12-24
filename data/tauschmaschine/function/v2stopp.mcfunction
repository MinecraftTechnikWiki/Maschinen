# Das Punkte-Ziel wird gelöscht.
scoreboard objectives remove PZTausM.2Wert

# Der Datenspeicher wird geleert.
data remove storage tauschmaschine:v2daten "EigTausM.2Handel"

# Alle Gegenstände die durch die Tauschmaschine gegeben wurden, werden entfernt.
clear @a *[minecraft:custom_data~{EigTausM.2Alle:true}]

# Die Güterlore wird geleert, bevor sie gelöscht wird, damit sie nichts droppt.
execute as @e[type=minecraft:chest_minecart,tag=EtiTausM.2Menu] run data remove entity @s Items

# Gegenstände die auf den Boden geworfen sind, werden mit einem Etikett ausgestattet und alle Objekte mit diesem Etikett werden entfernt.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigTausM.2Alle:true}] run kill @s
kill @e[tag=EtiTausM.2Alle]
