# Ein Punkte-Ziel wird erstellt um den Auslöser zu ermöglichen.
scoreboard objectives add PZTausM.1Ausl trigger ["Tauschmaschine.1: ",{"text":"Auslöser","bold":true}]

# Ein Datenspeicher wird angelegt in dem Daten-Vergleiche durchgeführt werden können.
data merge storage tauschmaschine:v1daten {EigTausM.1Handel:""}

# Spieler erhalten 16 Rüstungsständer um die Tauschmaschine zu erstellen.
give @a[distance=..15] minecraft:armor_stand[minecraft:entity_data={Invisible:true,Marker:true,Pose:{LeftArm:[270.0f,0.0f,0.0f],RightArm:[270.0f,0.0f,0.0f]},ShowArms:true,Small:true,Tags:["EtiTausM.1Alle","EtiTausM.1Schild","EtiTausM.1Erstellen","EtiTausM.1Ware","EtiTausM.1ErsteWare"],id:"minecraft:armor_stand"},minecraft:lore=['"Platziere den Rüstungsständer"','"um ein Schild zu erzeugen"','"auf dem man Angebote festlegen kann"'],minecraft:custom_name='{"text":"Tauschautomat","bold":true}',minecraft:custom_data={EigTausM.1Alle:true},minecraft:enchantment_glint_override=true] 16
