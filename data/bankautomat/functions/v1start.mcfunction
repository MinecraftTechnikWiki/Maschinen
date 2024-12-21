# Zwei Punkte-Ziele für den Kontostand und den Auslöser werden erstellt.
scoreboard objectives add PZBankA.1Wert dummy ["Bankautomat.1: ",{"text":"Kontostand","bold":true}]
scoreboard objectives add PZBankA.1Ausl trigger ["Bankautomat.1: ",{"text":"Auslöser","bold":true}]

# Eine Konstante für das Rechnen.
scoreboard players set KonstBankA.1ZWEI PZBankA.1Wert 2

# Spieler im Umkreis von 15 Metern bekommen 16 Rüstungsständer und 64 Smaragde.
give @a[distance=..15] minecraft:armor_stand[minecraft:entity_data={CustomName:'{"text":"Bankautomat","color":"gold","bold":true}',CustomNameVisible:true,Invisible:true,NoGravity:true,Tags:["EtiBankA.1Alle","EtiBankA.1Automat"],id:"minecraft:armor_stand"},minecraft:lore=['"Platziere den Rüstungsständer"','"um einen Bankautomat"','"zu erstellen"'],minecraft:custom_name='{"text":"Bankautomat","color":"gold","bold":true}',minecraft:custom_data={EigBankA.1Alle:true}] 16

give @a[distance=..15] minecraft:emerald[minecraft:custom_data={EigBankA.1Alle:true}] 64
