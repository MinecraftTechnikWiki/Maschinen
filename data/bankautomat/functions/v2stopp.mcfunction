
scoreboard objectives remove PZBankA.2Nr
scoreboard objectives remove PZBankA.2Wert
scoreboard objectives remove PZBankA.2Ausl
scoreboard objectives remove PZBankA.2Auswahl

tag @a[tag=EtiBankA.2Dabei] remove EtiBankA.2Dabei
tag @a[tag=EtiBankA.2SpielerNummer] remove EtiBankA.2SpielerNummer

clear @a[nbt={Inventory:[{tag:{EigBankA.2Alle:true} } ] }] minecraft:emerald
clear @a minecraft:armor_stand{EigBankA.2Alle:true}

execute at @e[type=minecraft:armor_stand,tag=EtiBankA.2Automat] run setblock ~ ~ ~ minecraft:air replace

tag @e[type=minecraft:item,nbt={Item:{tag:{EigBankA.2Alle:true} } }] add EtiBankA.2Alle
kill @e[tag=EtiBankA.2Alle]
