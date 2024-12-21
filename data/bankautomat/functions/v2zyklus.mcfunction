
execute as @e[type=minecraft:armor_stand,tag=EtiBankA.2Automat] at @s run function bankautomat:v2automat

#execute as @e[type=minecraft:armor_stand,tag=EtiBankA.2Werkbank] at @s run function bankautomat:v2werkbank


execute as @e[type=minecraft:armor_stand,tag=EtiBankA.2Automat] at @s run teleport @s ~ ~ ~ ~5 0
execute at @e[type=minecraft:armor_stand,tag=EtiBankA.2Automat] run particle minecraft:totem_of_undying ^ ^0.5 ^5 0 0 0 0.1 10 force @a[distance=..15]

execute as @e[type=minecraft:armor_stand,tag=EtiBankA.2Automat] unless entity @s[scores={PZBankA.2Wert=1..}] at @s unless entity @e[distance=1..10,type=minecraft:armor_stand,tag=EtiBankA.2Automat,limit=1] store success score @s PZBankA.2Wert run setblock ~ ~ ~ minecraft:crafting_table replace
execute as @e[type=minecraft:armor_stand,tag=EtiBankA.2Automat] at @s store success score @s PZBankA.2Ausl if block ~ ~ ~ minecraft:crafting_table

execute at @e[type=minecraft:armor_stand,tag=EtiBankA.2Automat,scores={PZBankA.2Ausl=0}] run summon minecraft:item ~ ~ ~ {Item:{components:{"minecraft:custom_data":{EigBankA.2Alle:true},"minecraft:custom_name":'{"text":"Bankautomat","color":"dark_purple","bold":true}',"minecraft:entity_data":{CustomName:'{"text":"Bankautomat","color":"dark_purple","bold":true}',CustomNameVisible:true,Invisible:true,NoGravity:true,Tags:["EtiBankA.2Alle","EtiBankA.2Automat"],id:"minecraft:armor_stand"},"minecraft:lore":['"Platziere den Rüstungsständer"','"um einen Bankautomat"','"zu erstellen"']},count:1,id:"minecraft:armor_stand"},Motion:[0.0d,0.3d,0.0d]}

kill @e[type=minecraft:armor_stand,tag=EtiBankA.2Automat,scores={PZBankA.2Ausl=0}]

execute as @a at @s if entity @e[distance=..5,type=minecraft:armor_stand,tag=EtiBankA.2Automat,sort=nearest,limit=1] run tag @s add EtiBankA.2Anwesend

scoreboard players set @a[tag=EtiBankA.2Anwesend,tag=!EtiBankA.2Dabei] PZBankA.2Ausl -99
scoreboard players reset @a[tag=!EtiBankA.2Anwesend,tag=EtiBankA.2Dabei] PZBankA.2Ausl

execute as @a[tag=EtiBankA.2Anwesend] unless entity @s[scores={PZBankA.2Ausl=0}] at @s as @e[distance=..5,type=minecraft:armor_stand,tag=EtiBankA.2Automat,sort=nearest,limit=1] run function bankautomat:v2ausloeser

tag @a[tag=EtiBankA.2Anwesend,tag=!EtiBankA.2Dabei] add EtiBankA.2Dabei
tag @a[tag=!EtiBankA.2Anwesend,tag=EtiBankA.2Dabei] remove EtiBankA.2Dabei

tag @a[tag=EtiBankA.2Anwesend] remove EtiBankA.2Anwesend
