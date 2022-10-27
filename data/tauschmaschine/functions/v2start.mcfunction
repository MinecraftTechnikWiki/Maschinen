# Das Punkte-Ziel für die verschiedenen Werte wird erstellt.
scoreboard objectives add PZTausM.2Wert dummy ["Tauschmaschine.2: ",{"text":"Wert der Variablen","bold":true}]

# Der Datenspeicher für das Vergleichen von Daten wird angelegt.
data merge storage tauschmaschine:v2daten {EigTausM.2Handel:""}

# Spieler im Umkreis von 15 Blöcken erhalten einen Rüstungsständer, mit dem sie Tauschmaschinen platzieren können.
give @a[distance=..15] minecraft:armor_stand{EigTausM.2Alle:true,Enchantments:[{id:-1}],display:{Name:'{"text":"Tauschautomat","bold":true}',Lore:['"Platziere den Rüstungsständer"','"um einen Tauschautomat"','"zu erstellen."']},EntityTag:{Small:true,Invisible:true,Marker:true,NoGravity:true,CustomNameVisible:true,CustomName:'{"text":"Tauschautomat","color":"gold","bold":true}',Tags:["EtiTausM.2Alle","EtiTausM.2Erstellen","EtiTausM.2Automat"],ArmorItems:[{},{},{},{id:"minecraft:chest",Count:1b} ] } } 16
