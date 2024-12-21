
execute if entity @s[tag=!EtiBankA.2Werkbank] if entity @e[distance=..10,type=minecraft:armor_stand,tag=EtiBankA.2Werkbank] run tag @s add EtiBankA.2Werkbank
execute if entity @s[tag=!EtiBankA.2Werkbank] unless block ~ ~ ~ minecraft:crafting_table run setblock ~ ~ ~ minecraft:crafting_table replace
execute if entity @s[tag=!EtiBankA.2Werkbank] if block ~ ~ ~ minecraft:crafting_table run tag @s add EtiBankA.2Werkbank

execute if entity @s[tag=EtiBankA.2Werkbank] unless block ~ ~ ~ minecraft:crafting_table run summon minecraft:item ~ ~ ~ {Item:{components:{"minecraft:custom_data":{EigBankA.2Alle:true},"minecraft:custom_name":'{"text":"Bankautomat","color":"dark_purple","bold":true}',"minecraft:entity_data":{CustomName:'{"text":"Bankautomat","color":"dark_purple","bold":true}',CustomNameVisible:true,Invisible:true,NoGravity:true,Tags:["EtiBankA.2Alle","EtiBankA.2Automat"],id:"minecraft:armor_stand"},"minecraft:lore":['"Platziere den Rüstungsständer"','"um einen Bankautomat"','"zu erstellen"']},count:1,id:"minecraft:armor_stand"},Motion:[0.0d,0.3d,0.0d]}
execute if entity @s[tag=EtiBankA.2Werkbank] unless block ~ ~ ~ minecraft:crafting_table run kill @s
