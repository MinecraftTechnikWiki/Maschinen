# Es wird dem Spieler entsprechend so viel abgezogen wie er es eingestellt hat.
execute if score VarBankA.1Anzahl PZBankA.1Wert matches 64.. run clear @s minecraft:emerald 64
execute if score VarBankA.1Anzahl PZBankA.1Wert matches 64.. run scoreboard players remove VarBankA.1Anzahl PZBankA.1Wert 64

execute if score VarBankA.1Anzahl PZBankA.1Wert matches 32.. run clear @s minecraft:emerald 32
execute if score VarBankA.1Anzahl PZBankA.1Wert matches 32.. run scoreboard players remove VarBankA.1Anzahl PZBankA.1Wert 32

execute if score VarBankA.1Anzahl PZBankA.1Wert matches 16.. run clear @s minecraft:emerald 16
execute if score VarBankA.1Anzahl PZBankA.1Wert matches 16.. run scoreboard players remove VarBankA.1Anzahl PZBankA.1Wert 16

execute if score VarBankA.1Anzahl PZBankA.1Wert matches 8.. run clear @s minecraft:emerald 8
execute if score VarBankA.1Anzahl PZBankA.1Wert matches 8.. run scoreboard players remove VarBankA.1Anzahl PZBankA.1Wert 8

execute if score VarBankA.1Anzahl PZBankA.1Wert matches 4.. run clear @s minecraft:emerald 4
execute if score VarBankA.1Anzahl PZBankA.1Wert matches 4.. run scoreboard players remove VarBankA.1Anzahl PZBankA.1Wert 4

execute if score VarBankA.1Anzahl PZBankA.1Wert matches 2.. run clear @s minecraft:emerald 2
execute if score VarBankA.1Anzahl PZBankA.1Wert matches 2.. run scoreboard players remove VarBankA.1Anzahl PZBankA.1Wert 2

execute if score VarBankA.1Anzahl PZBankA.1Wert matches 1.. run clear @s minecraft:emerald 1
execute if score VarBankA.1Anzahl PZBankA.1Wert matches 1.. run scoreboard players remove VarBankA.1Anzahl PZBankA.1Wert 1

# Wenn noch immer nicht alle Gegenstände abgezogen wurden, wird diese Funktion erneut aufgerufen.
execute if score VarBankA.1Anzahl PZBankA.1Wert matches 1.. run function bankautomat:v1buchen
