
scoreboard objectives add PZBankA.2Nr dummy ["Bankautomat.2: ",{"text":"Kontonummer","bold":true}]
scoreboard objectives add PZBankA.2Wert dummy ["Bankautomat.2: ",{"text":"Kontostand","bold":true}]
scoreboard objectives add PZBankA.2Ausl trigger ["Bankautomat.2: ",{"text":"Klick","bold":true}]
scoreboard objectives add PZBankA.2Auswahl dummy ["Bankautomat.2: ",{"text":"Auswahl des Menüs","bold":true}]

scoreboard players set KonstBankA.2ZWEI PZBankA.2Wert 2

data merge storage bankautomat:v2daten {EigBankA.2Konto:{},EigBankA.2Konten:[]}

# Spieler im Umkreis von 15 Metern bekommen 16 Rüstungsständer und 64 Smaragde.
give @a[distance=..15] minecraft:armor_stand[minecraft:entity_data={CustomName:'{"text":"Bankautomat","color":"red","bold":true}',CustomNameVisible:true,Invisible:true,NoGravity:true,Tags:["EtiBankA.2Alle","EtiBankA.2Automat"],id:"minecraft:armor_stand"},minecraft:lore=['"Platziere den Rüstungsständer"','"um einen Bankautomat"','"zu erstellen"'],minecraft:custom_name='{"text":"Bankautomat","color":"red","bold":true}',minecraft:custom_data={EigBankA.2Alle:true}] 16

give @a[distance=..15] minecraft:emerald[minecraft:custom_data={EigBankA.2Alle:true}] 64
