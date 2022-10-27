# Die zwei Punkte-Ziele werden entfernt.
scoreboard objectives remove PZBankA.1Wert
scoreboard objectives remove PZBankA.1Ausl

# Die Gegenstände werden aus dem Inventar gelöscht.
clear @a[nbt={Inventory:[{tag:{EigBankA.1Alle:true} } ] }] minecraft:emerald
clear @a minecraft:armor_stand{EigBankA.1Alle:true}

# Das eventuell noch vorhandene Etikett wird entfernt.
tag @a[tag=EtiBankA.1Dabei] remove EtiBankA.1Dabei

# An der Position des Automaten wird die Werkbank entfernt.
execute at @e[type=minecraft:armor_stand,tag=EtiBankA.1Automat] run setblock ~ ~ ~ minecraft:air replace

# Gedroppte Gegenstände und die Rüstungsständer werden entfernt.
tag @e[type=minecraft:item,nbt={Item:{tag:{EigBankA.1Alle:true} } }] add EtiBankA.1Alle
kill @e[tag=EtiBankA.1Alle]
