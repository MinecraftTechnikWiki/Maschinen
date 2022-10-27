# Zwei Punkte-Ziele für den Kontostand und den Auslöser werden erstellt.
scoreboard objectives add PZBankA.1Wert dummy ["Bankautomat.1: ",{"text":"Kontostand","bold":true}]
scoreboard objectives add PZBankA.1Ausl trigger ["Bankautomat.1: ",{"text":"Auslöser","bold":true}]

# Eine Konstante für das Rechnen.
scoreboard players set KonstBankA.1ZWEI PZBankA.1Wert 2

# Spieler im Umkreis von 15 Metern bekommen 16 Rüstungsständer und 64 Smaragde.
give @a[distance=..15] minecraft:armor_stand{EigBankA.1Alle:true,display:{Name:'{"text":"Bankautomat","color":"gold","bold":true}',Lore:['"Platziere den Rüstungsständer"','"um einen Bankautomat"','"zu erstellen"'] },EntityTag:{NoGravity:true,Invisible:true,CustomNameVisible:true,CustomName:'{"text":"Bankautomat","color":"gold","bold":true}',Tags:["EtiBankA.1Alle","EtiBankA.1Automat"]} } 16

give @a[distance=..15] minecraft:emerald{EigBankA.1Alle:true} 64
