
scoreboard players add VarBankA.2SpielerNummer PZBankA.2Nr 1
scoreboard players operation @s PZBankA.2Nr = VarBankA.2SpielerNummer PZBankA.2Nr

data modify storage bankautomat:v2daten "EigBankA.2Konten" prepend value {EigBankA.2Nummer:-1,EigBankA.2Betrag:0}
execute store result storage bankautomat:v2daten "EigBankA.2Konten"[0]."EigBankA.2Nummer" int 1 run scoreboard players get @s PZBankA.2Nr

scoreboard players add @s PZBankA.2Wert 0
scoreboard players set @s PZBankA.2Auswahl 0

tag @s add EtiBankA.2SpielerNummer
