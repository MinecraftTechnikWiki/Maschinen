
execute store result score VarBankA.2Konto PZBankA.2Nr run data get storage bankautomat:v2daten "EigBankA.2Konten"[0]."EigBankA.2Nummer"

execute if score VarBankA.2Betrag PZBankA.2Wert matches 0 if score VarBankA.2Konto PZBankA.2Nr = @s PZBankA.2Nr store result score VarBankA.2Betrag PZBankA.2Wert run data get storage bankautomat:v2daten "EigBankA.2Konten"[0]."EigBankA.2Betrag"

execute if score VarBankA.2Betrag PZBankA.2Wert matches 1.. if score VarBankA.2Konto PZBankA.2Nr = @s PZBankA.2Nr store result storage bankautomat:v2daten "EigBankA.2Konten"[0]."EigBankA.2Betrag" int 1 run scoreboard players get VarBankA.2Betrag PZBankA.2Nr

#execute unless score VarBankA.2Konto PZBankA.2Nr = @s PZBankA.2Nr if data storage bankautomat:v2daten "EigBankA.2Konten"[] run function bankautomat:v2konto_spieler
#execute store result storage bankautomat:v2daten "EigBankA.2Konten"[-1]."EigBankA.2Nummer" int 1 run scoreboard players get @s PZBankA.2Nr

execute unless score VarBankA.2Konto PZBankA.2Nr = @s PZBankA.2Nr run data modify storage bankautomat:v2daten "EigBankA.2Konten" append from storage bankautomat:v2daten "EigBankA.2Konten"[0]
execute unless score VarBankA.2Konto PZBankA.2Nr = @s PZBankA.2Nr run data remove storage bankautomat:v2daten "EigBankA.2Konten"[0]

execute unless score VarBankA.2Konto PZBankA.2Nr = @s PZBankA.2Nr run function bankautomat:v2konten

#scoreboard players add VarBankA.2AktuellePosition PZBankA.2Ausl 1
#execute if score VarBankA.2AktuellePosition PZBankA.2Ausl < VarBankA.2Laenge PZBankA.2Ausl run function bankautomat:v2konten
