# Die zwei Punkte-Ziele werden entfernt.
scoreboard objectives remove PZBankA.1Wert
scoreboard objectives remove PZBankA.1Ausl

# Die Gegenstände werden aus dem Inventar gelöscht.
clear @a[nbt={Inventory:[{components:{"minecraft:custom_data":{EigBankA.1Alle:true} } } ] }] minecraft:emerald
clear @a minecraft:armor_stand[minecraft:custom_data~{EigBankA.1Alle:true}]

# Das eventuell noch vorhandene Etikett wird entfernt.
tag @a[tag=EtiBankA.1Dabei] remove EtiBankA.1Dabei

# An der Position des Automaten wird die Werkbank entfernt.
execute at @e[type=minecraft:armor_stand,tag=EtiBankA.1Automat] run setblock ~ ~ ~ minecraft:air replace

# Gedroppte Gegenstände und die Rüstungsständer werden entfernt.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigBankA.1Alle:true}] run kill @s
kill @e[tag=EtiBankA.1Alle]
