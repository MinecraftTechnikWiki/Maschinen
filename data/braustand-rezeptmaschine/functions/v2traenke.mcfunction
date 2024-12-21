# Es wird für die erste Zutat geprüft welcher Trank vorliegt und darauf aufbauend wird der entsprechende ausgabe-Trank in den Datenspeicher kopiert.
execute if entity @s[scores={PZBrRezM.2Zut=1}] store success score VarBrRezM.2Brauen PZBrRezM.2Zut run data modify storage braustand-rezeptmaschine:v2daten "EigBrRezM.2Trank".components.minecraft:potion_contents{potion:"minecraft:night_vision"} set value {potion:"minecraft:water",custom_color:255255255,custom_effects:[{id:"minecraft:blindness",amplifier:0b,duration:800}],custom_name:'{"text":"Trank der Blindheit","italic":false}'}

execute if entity @s[scores={PZBrRezM.2Zut=1}] if score VarBrRezM.2Brauen PZBrRezM.2Zut matches 0 store success score VarBrRezM.2Brauen PZBrRezM.2Zut run data modify storage braustand-rezeptmaschine:v2daten "EigBrRezM.2Trank".components.minecraft:potion_contents{potion:"minecraft:strength"}.potion set value "minecraft:weakness"

execute if entity @s[scores={PZBrRezM.2Zut=1}] if score VarBrRezM.2Brauen PZBrRezM.2Zut matches 0 store success score VarBrRezM.2Brauen PZBrRezM.2Zut run data modify storage braustand-rezeptmaschine:v2daten "EigBrRezM.2Trank".components.minecraft:potion_contents{potion:"minecraft:luck"} set value {potion:"minecraft:water",custom_color:999999999,custom_effects:[{id:"minecraft:unluck",amplifier:0b,duration:800}],custom_name:'{"text":"Trank des Pechs","italic":false}'}

execute if entity @s[scores={PZBrRezM.2Zut=1}] if score VarBrRezM.2Brauen PZBrRezM.2Zut matches 0 store success score VarBrRezM.2Brauen PZBrRezM.2Zut run data modify storage braustand-rezeptmaschine:v2daten "EigBrRezM.2Trank".components.minecraft:potion_contents{potion:"minecraft:regeneration"}.potion set value "minecraft:poison"
execute if entity @s[scores={PZBrRezM.2Zut=1}] if score VarBrRezM.2Brauen PZBrRezM.2Zut matches 0 store success score VarBrRezM.2Brauen PZBrRezM.2Zut run data modify storage braustand-rezeptmaschine:v2daten "EigBrRezM.2Trank".components.minecraft:potion_contents{potion:"minecraft:swiftness"}.potion set value "minecraft:slowness"

# Für die zweite Zutat wird der Trank zu einem Wurftrank umgewandelt ohne die anderen Daten zu überschreiben.
execute if entity @s[scores={PZBrRezM.2Zut=2}] store success score VarBrRezM.2Brauen PZBrRezM.2Zut run data modify storage braustand-rezeptmaschine:v2daten "EigBrRezM.2Trank"{id:"minecraft:potion"}.id set value "minecraft:splash_potion"

# Für die dritte Zutat wird der Trank zu einem Verweiltrank umgewandelt ohne die anderen Daten zu überschreiben.
execute if entity @s[scores={PZBrRezM.2Zut=3}] store success score VarBrRezM.2Brauen PZBrRezM.2Zut run data modify storage braustand-rezeptmaschine:v2daten "EigBrRezM.2Trank"{id:"minecraft:splash_potion"}.id set value "minecraft:lingering_potion"

# Wenn ein Trank gebraut werden konnte, besitzt die Variable einen Wert von eins und nur dann wird ein Brau-Geräusch abgespielt.
execute if score VarBrRezM.2Brauen PZBrRezM.2Zut matches 1 run playsound minecraft:block.brewing_stand.brew master @a[distance=..15] ~ ~ ~ 1 1 0.1
