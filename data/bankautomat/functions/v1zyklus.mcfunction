# Um den Automaten wird eine Kreislinie gezogen.
execute as @e[type=minecraft:armor_stand,tag=EtiBankA.1Automat] at @s run teleport @s ~ ~ ~ ~5 0
execute at @e[type=minecraft:armor_stand,tag=EtiBankA.1Automat] run particle minecraft:totem_of_undying ^ ^0.5 ^5 0 0 0 0.1 10 force @a[distance=..15]

# Wenn der Automat das erste mal gesetzt wurde und kein anderer Automat in der Nähe ist, wird eine Werkbank an dessen Stelle gesetzt. Ebenso bekommt er den Wert eins dafür.
execute as @e[type=minecraft:armor_stand,tag=EtiBankA.1Automat] unless entity @s[scores={PZBankA.1Wert=1..}] at @s unless entity @e[distance=1..10,type=minecraft:armor_stand,tag=EtiBankA.1Automat,limit=1] store success score @s PZBankA.1Wert run setblock ~ ~ ~ minecraft:crafting_table replace

# Je nach dem ob an der Position des Automatens eine Werkbank ist, wird ihm der Wert null oder eins gegeben.
execute as @e[type=minecraft:armor_stand,tag=EtiBankA.1Automat] at @s store success score @s PZBankA.1Ausl if block ~ ~ ~ minecraft:crafting_table

# Wenn keine Werkbank vorhanden ist, wird ein Drop erzeugt und der Automat-Rüstungsständer wird entfernt.
execute at @e[type=minecraft:armor_stand,tag=EtiBankA.1Automat,scores={PZBankA.1Ausl=0}] run summon minecraft:item ~ ~ ~ {Item:{components:{"minecraft:custom_data":{EigBankA.1Alle:true},"minecraft:custom_name":'{"text":"Bankautomat","color":"dark_purple","bold":true}',"minecraft:entity_data":{CustomName:'{"text":"Bankautomat","color":"dark_purple","bold":true}',CustomNameVisible:true,Invisible:true,NoGravity:true,Tags:["EtiBankA.1Alle","EtiBankA.1Automat"],id:"minecraft:armor_stand"},"minecraft:lore":['"Platziere den Rüstungsständer"','"um einen Bankautomat"','"zu erstellen"']},count:1,id:"minecraft:armor_stand"},Motion:[0.0d,0.3d,0.0d]}

kill @e[type=minecraft:armor_stand,tag=EtiBankA.1Automat,scores={PZBankA.1Ausl=0}]

# Wenn Spieler sich dem Automaten nähern, wird ihnen ein Etikett gegeben.
execute as @a at @s if entity @e[distance=..5,type=minecraft:armor_stand,tag=EtiBankA.1Automat,sort=nearest,limit=1] run tag @s add EtiBankA.1Anwesend

# Wenn Spieler erst gerade dabei sind, wird ihnen der Auslöse-Wert gesetzt, ansonsten wieder entfernt.
scoreboard players set @a[tag=EtiBankA.1Anwesend,tag=!EtiBankA.1Dabei] PZBankA.1Ausl -99
scoreboard players reset @a[tag=!EtiBankA.1Anwesend,tag=EtiBankA.1Dabei] PZBankA.1Ausl

# Wenn Spieler beim Automaten sind und dabei auf die Schaltflächen im Chat geklickt haben, wird die Auslöser-Funktion geladen.
execute as @a[tag=EtiBankA.1Anwesend] unless entity @s[scores={PZBankA.1Ausl=0}] at @s as @e[distance=..5,type=minecraft:armor_stand,tag=EtiBankA.1Automat,sort=nearest,limit=1] run function bankautomat:v1ausloeser

# Je nach dem, ob die Spieler gerade beim Automaten sind oder nicht wird ihnen dementsprechend ein Etikett gegeben oder entfernt.
tag @a[tag=EtiBankA.1Anwesend,tag=!EtiBankA.1Dabei] add EtiBankA.1Dabei
tag @a[tag=!EtiBankA.1Anwesend,tag=EtiBankA.1Dabei] remove EtiBankA.1Dabei

# Das Etikett wird wieder entfernt.
tag @a[tag=EtiBankA.1Anwesend] remove EtiBankA.1Anwesend
