# Das Punkte-Ziel für die verschiedenen Werte wird erstellt.
scoreboard objectives add PZTausM.2Wert dummy ["Tauschmaschine.2: ",{"text":"Wert der Variablen","bold":true}]

# Der Datenspeicher für das Vergleichen von Daten wird angelegt.
data merge storage tauschmaschine:v2daten {EigTausM.2Handel:""}

# Spieler im Umkreis von 15 Blöcken erhalten einen Rüstungsständer, mit dem sie Tauschmaschinen platzieren können.
give @a[distance=..15] minecraft:armor_stand[minecraft:entity_data={ArmorItems:[{},{},{},{count:1,id:"minecraft:chest"}],CustomName:'{"text":"Tauschautomat","color":"gold","bold":true}',CustomNameVisible:true,Invisible:true,Marker:true,NoGravity:true,Small:true,Tags:["EtiTausM.2Alle","EtiTausM.2Erstellen","EtiTausM.2Automat"],id:"minecraft:armor_stand"},minecraft:lore=['"Platziere den Rüstungsständer"','"um einen Tauschautomat"','"zu erstellen."'],minecraft:custom_name='{"text":"Tauschautomat","bold":true}',minecraft:custom_data={EigTausM.2Alle:true},minecraft:enchantment_glint_override=true] 16
