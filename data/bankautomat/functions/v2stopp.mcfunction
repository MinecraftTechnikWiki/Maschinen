
scoreboard objectives remove PZBankA.2Nr
scoreboard objectives remove PZBankA.2Wert
scoreboard objectives remove PZBankA.2Ausl
scoreboard objectives remove PZBankA.2Auswahl

tag @a[tag=EtiBankA.2Dabei] remove EtiBankA.2Dabei
tag @a[tag=EtiBankA.2SpielerNummer] remove EtiBankA.2SpielerNummer

clear @a[nbt={Inventory:[{components:{"minecraft:custom_data":{EigBankA.2Alle:true} } } ] }] minecraft:emerald
clear @a minecraft:armor_stand[minecraft:custom_data~{EigBankA.2Alle:true}]

execute at @e[type=minecraft:armor_stand,tag=EtiBankA.2Automat] run setblock ~ ~ ~ minecraft:air replace

execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigBankA.2Alle:true}] run kill @s
kill @e[tag=EtiBankA.2Alle]
