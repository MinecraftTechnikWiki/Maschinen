# Es wird für die erste Zutat geprüft welcher Trank vorliegt und darauf aufbauend wird der entsprechende ausgabe-Trank in den Datenspeicher kopiert.
execute if entity @s[scores={PZBrRezM.2Zut=1}] store success score VarBrRezM.2Brauen PZBrRezM.2Zut run data modify storage braustand-rezeptmaschine:v2daten "EigBrRezM.2Trank".tag{Potion:"minecraft:night_vision"} set value {Potion:"minecraft:water",CustomPotionColor:255255255,CustomPotionEffects:[{Id:15b,Amplifier:0b,Duration:800}],display:{Name:'{"text":"Trank der Blindheit","italic":false}'} }

execute if entity @s[scores={PZBrRezM.2Zut=1}] if score VarBrRezM.2Brauen PZBrRezM.2Zut matches 0 store success score VarBrRezM.2Brauen PZBrRezM.2Zut run data modify storage braustand-rezeptmaschine:v2daten "EigBrRezM.2Trank".tag{Potion:"minecraft:strength"}.Potion set value "minecraft:weakness"

execute if entity @s[scores={PZBrRezM.2Zut=1}] if score VarBrRezM.2Brauen PZBrRezM.2Zut matches 0 store success score VarBrRezM.2Brauen PZBrRezM.2Zut run data modify storage braustand-rezeptmaschine:v2daten "EigBrRezM.2Trank".tag{Potion:"minecraft:luck"} set value {Potion:"minecraft:water",CustomPotionColor:999999999,CustomPotionEffects:[{Id:27b,Amplifier:0b,Duration:800}],display:{Name:'{"text":"Trank des Pechs","italic":false}'} }

execute if entity @s[scores={PZBrRezM.2Zut=1}] if score VarBrRezM.2Brauen PZBrRezM.2Zut matches 0 store success score VarBrRezM.2Brauen PZBrRezM.2Zut run data modify storage braustand-rezeptmaschine:v2daten "EigBrRezM.2Trank".tag{Potion:"minecraft:regeneration"}.Potion set value "minecraft:poison"
execute if entity @s[scores={PZBrRezM.2Zut=1}] if score VarBrRezM.2Brauen PZBrRezM.2Zut matches 0 store success score VarBrRezM.2Brauen PZBrRezM.2Zut run data modify storage braustand-rezeptmaschine:v2daten "EigBrRezM.2Trank".tag{Potion:"minecraft:swiftness"}.Potion set value "minecraft:slowness"

# Für die zweite Zutat wird der Trank zu einem Wurftran umgewandelt ohne die anderen Daten zu überschreiben.
execute if entity @s[scores={PZBrRezM.2Zut=2}] store success score VarBrRezM.2Brauen PZBrRezM.2Zut run data modify storage braustand-rezeptmaschine:v2daten "EigBrRezM.2Trank"{id:"minecraft:potion"}.id set value "minecraft:splash_potion"

# Für die dritte Zutat wird der Trank zu einem Verweiltrank umgewandelt ohne die anderen Daten zu überschreiben.
execute if entity @s[scores={PZBrRezM.2Zut=3}] store success score VarBrRezM.2Brauen PZBrRezM.2Zut run data modify storage braustand-rezeptmaschine:v2daten "EigBrRezM.2Trank"{id:"minecraft:splash_potion"}.id set value "minecraft:lingering_potion"

# Wenn ein Trank gebraut werden konnte, besitzt die Variable einen Wert von eins und nur dann wird ein Brau-Geräusch abgespielt.
execute if score VarBrRezM.2Brauen PZBrRezM.2Zut matches 1 run playsound minecraft:block.brewing_stand.brew master @a[distance=..15] ~ ~ ~ 1 1 0.1
