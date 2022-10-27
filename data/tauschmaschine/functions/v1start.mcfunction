# Ein Punkte-Ziel wird erstellt um den Auslöser zu ermöglichen.
scoreboard objectives add PZTausM.1Ausl trigger ["Tauschmaschine.1: ",{"text":"Auslöser","bold":true}]

# Ein Datenspeicher wird angelegt in dem Daten-Vergleiche durchgeführt werden können.
data merge storage tauschmaschine:v1daten {EigTausM.1Handel:""}

# Spieler erhalten 16 Rüstungsständer um die Tauschmaschine zu erstellen.
give @a[distance=..15] minecraft:armor_stand{EigTausM.1Alle:true,Enchantments:[{id:-1}],display:{Name:'{"text":"Tauschautomat","bold":true}',Lore:['"Platziere den Rüstungsständer"','"um ein Schild zu erzeugen"','"auf dem man Angebote festlegen kann"'] },EntityTag:{Small:true,Marker:true,Invisible:true,ShowArms:true,Pose:{LeftArm:[270.0f,0.0f,0.0f],RightArm:[270.0f,0.0f,0.0f]},Tags:["EtiTausM.1Alle","EtiTausM.1Schild","EtiTausM.1Erstellen","EtiTausM.1Ware","EtiTausM.1ErsteWare"] } } 16
