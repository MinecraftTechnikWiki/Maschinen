# Wenn an der Position des Automaten noch kein Markierer erzeugt wurde, wird einer erzeugt und der Automat bekommt den Wert eins.
execute as @e[type=minecraft:armor_stand,tag=EtiTausM.2Automat] unless entity @s[scores={PZTausM.2Wert=1}] at @s store result score @s PZTausM.2Wert run summon minecraft:marker ~ ~ ~ {Tags:["EtiTausM.2Alle","EtiTausM.2Handel"],data:{EigTausM.2Handel:[[{Slot:11b},{Slot:15b}]]} }

# Wenn in der Nähe des Automaten ein Spieler ist, bekommt dieser ein Etikett.
execute as @e[type=minecraft:armor_stand,tag=EtiTausM.2Automat] at @s if entity @p[distance=..5] run tag @s add EtiTausM.2Anwesend

# Wenn der Spieler gerade erst dabei ist, wird ein Rüstungsständer mit der Güterlore erzeugt. Dieser trägt die Lore, da sie alleine sonst verschiebbar wäre.
execute at @e[type=minecraft:armor_stand,tag=EtiTausM.2Anwesend,tag=!EtiTausM.2Dabei] run summon minecraft:armor_stand ~ ~0.5 ~ {Small:true,Invisible:true,Marker:true,NoGravity:true,Tags:["EtiTausM.2Alle","EtiTausM.2Menu"],Passengers:[{id:"minecraft:chest_minecart",NoGravity:true,Tags:["EtiTausM.2Alle","EtiTausM.2Menu"] } ] }

# Wenn kein Spieler mehr anwesend ist, wird die Güterlore wieder entfernt.
execute at @e[type=minecraft:armor_stand,tag=!EtiTausM.2Anwesend,tag=EtiTausM.2Dabei] run data remove entity @e[distance=..1,type=minecraft:chest_minecart,tag=EtiTausM.2Menu,sort=nearest,limit=1] Items
execute at @e[type=minecraft:armor_stand,tag=!EtiTausM.2Anwesend,tag=EtiTausM.2Dabei] run kill @e[distance=..1,tag=EtiTausM.2Menu,sort=nearest,limit=2]

# Die Anzahl der Gegenstände wird ausgelesen und nur wenn die Güterlore nicht exakt die Anzahl hat, die normalerweise immer darin enthalten ist, wird die Menü-Funktion geladen.
execute as @e[type=minecraft:chest_minecart,tag=EtiTausM.2Menu] store result score @s PZTausM.2Wert run data get entity @s Items
execute as @e[type=minecraft:chest_minecart,tag=EtiTausM.2Menu] unless entity @s[scores={PZTausM.2Wert=25}] unless entity @s[scores={PZTausM.2Wert=27}] at @s run function tauschmaschine:v2menu

# Das Etikett wird abhängig der Situation hinzugefügt oder entfernt.
tag @e[type=minecraft:armor_stand,tag=EtiTausM.2Anwesend,tag=!EtiTausM.2Dabei] add EtiTausM.2Dabei
tag @e[type=minecraft:armor_stand,tag=!EtiTausM.2Anwesend,tag=EtiTausM.2Dabei] remove EtiTausM.2Dabei

# Das Etikett wird wieder entfernt.
tag @e[type=minecraft:armor_stand,tag=EtiTausM.2Anwesend] remove EtiTausM.2Anwesend
