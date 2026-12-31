# Alla huvudtabeller ärver från den här klassen.
# slumpa slår på hela tabellen. För händelserna i tabell 2 till 10 blir det en lista med färdiga meningar,
# och text ger bara själva händelsen, så att den går att använda mitt i en mening.
# Undertabellerna är metoder i sin huvudtabells klass.
#
# Prova en tabell:      puts Scenario.new.krig
# Prova en undertabell: puts Scenario.new.plats.land
class Tabell
  def initialize(scenario)
    @scenario = scenario
  end
  
  # Fyller i luckorna i en lista med texter, till exempel %{vatska}. Används när en konstant innehåller något som slumpas
  # Tabell.fyll(MAGITYPER, :vatska => 'vatten')
  def Tabell.fyll(texter, varden)
    return texter.map{|text| text % varden}
  end
  
  # Gör en text till en mening med stor bokstav och punkt
  def mening(text)
    # Texter som börjar med stor bokstav i sina egna tabeller får liten bokstav mitt i meningen
    text = text.gsub(/ (är|i|vid|mot|på|av|från|och|rasen|hos) (En|Ett|Människor|Robotar|Maskiner|Magiker|Övernaturliga|Rymdmonsterrasen|Rymdskurken|Rymdskurkarna|Förklädda) /){|ord| ord.downcase}
    text = text.strip.sub(/\A./){|c| c.upcase}
    return text =~ /[.!?]\z/ ? text : text + '.'
  end
  
  def to_s
    return [self.slumpa].flatten.join("\r\n")
  end
end
