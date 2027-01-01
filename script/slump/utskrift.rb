# Skriver ut ett scenario som ren text. All layout finns här, så att personer, planeter och raser ser likadana ut
#
# Utskrift.namn('Bagls')                    # Namnet med ett streck under
# Utskrift.falt('Storlek', 'Stora')         #   Storlek:       Stora
# Utskrift.lista('Ofärdigheter', ['Flyga']) #   Ofärdigheter:  - Flyga
# Alla tre returnerar en lista med rader, där långa texter är radbrutna och indragna till sin kolumn
class Utskrift
  RADBREDD   = 78
  INDRAG     = 2  # Så långt in börjar uppgifterna under ett namn
  FALTBREDD  = 16 # Plats för det längsta fältnamnet med kolon, 'Kommunikation:', och två mellanslag
  
  def Utskrift.namn(namn)
    return [namn, '-' * namn.length]
  end
  
  # Ett fält med sitt värde. Tomma värden ger inga rader
  def Utskrift.falt(namn, varde, bredd = RADBREDD)
    return [] if varde.blank?
    return Utskrift.kolumn(namn, Utskrift.stycke(varde, bredd - INDRAG - FALTBREDD))
  end
  
  # Ett fält med flera värden, ett på varje rad
  def Utskrift.lista(namn, varden, bredd = RADBREDD)
    return [] if varden.blank?
    rader = Array.new
    varden.each do |varde|
      Utskrift.stycke(varde, bredd - INDRAG - FALTBREDD - 2).each_with_index do |rad, i|
        rader << (i == 0 ? '- ' : '  ') + rad
      end
    end
    return Utskrift.kolumn(namn, rader)
  end
  
  # Sätt fältnamnet framför första raden och dra in resten lika långt
  def Utskrift.kolumn(namn, rader)
    ut = Array.new
    rader.each_with_index do |rad, i|
      ut << ' ' * INDRAG + (i == 0 ? "#{namn}:" : '').ljust(FALTBREDD) + rad
    end
    return ut
  end
  
  def Utskrift.dra_in(rader, antal)
    return rader.map{|rad| rad.blank? ? '' : ' ' * antal + rad}
  end
  
  # En uppgift med stor bokstav först, bruten till rader
  def Utskrift.stycke(text, bredd = RADBREDD)
    text = Tabell.putsa(text.to_s.strip).sub(/\A./){|c| c.upcase}
    text = text.chomp('.') unless text =~ /[.!?] / # En ensam uppgift är ingen mening och får ingen punkt
    return Utskrift.radbryt(text, bredd)
  end
  
  # Bryt en lång text till en lista med rader som går att läsa
  def Utskrift.radbryt(text, bredd = RADBREDD)
    rader = ['']
    text.split(' ').each do |ord|
      if rader.last.empty?
        rader[-1] = ord
      elsif rader.last.length + 1 + ord.length <= bredd
        rader[-1] += ' ' + ord
      else
        rader << ord
      end
    end
    return rader
  end
  
  def initialize(scenario)
    @scenario = scenario
  end
  
  # Skriv ut ett helt scenario
  def skriv_scenario
    huvud = @scenario.scenarioide
    texter = [@scenario.handelse(huvud, true).join(' ')]
    sidohandelser = @scenario.bihandelser
    texter.concat sidohandelser.map{|typ| @scenario.handelse(typ).join(' ')}
    
    puts
    self.rubrik("Scenario: #{@scenario.handelsenamn(huvud)}")
    puts Utskrift.radbryt('Det här är huvuduppgiften, det som spelet går ut på att lösa.')
    puts
    self.skriv_stycken(texter.first)
    self.skriv_sidohandelser(sidohandelser, texter.drop(1))
    self.skriv_register(texter.join(' '))
  end
  
  # Det som händer vid sidan av. Skriver ingenting om det inte finns några sidohändelser
  def skriv_sidohandelser(typer, texter)
    return if typer.blank?
    puts
    puts
    self.rubrik('Dessutom')
    puts Utskrift.radbryt(typer.length == 1 ? 'En sidohändelse. Den behöver inte lösas, men kan påverka resten av spelet.' :
                                              'Sidohändelser. De behöver inte lösas, men kan påverka resten av spelet.')
    typer.each_with_index do |typ, i|
      puts
      puts Utskrift.namn(@scenario.handelsenamn(typ))
      self.skriv_stycken(texter[i])
    end
  end
  
  # Skriv ut en löpande text. Varje radbrytning i texten blir ett nytt stycke
  def skriv_stycken(text)
    text.split("\n").each_with_index do |stycke, i|
      puts if i > 0
      puts Utskrift.radbryt(stycke)
    end
  end
  
  # Skriv ut alla personer, planeter och raser. De som nämns i texten kommer först
  def skriv_register(text = nil)
    self.skriv_grupp('Personer', @scenario.npcer, text)
    self.skriv_grupp('Planeter', @scenario.planets, text,
      'Observera att en befolkning på en planet kan ha en annan nivå av civilisation än resten av rasen. ' +
      'Det gäller speciellt människor som har spritt sig mycket genom årtusendena.')
    self.skriv_grupp('Raser', @scenario.raser, text)
  end
  
  def skriv_grupp(namn, register, text, forklaring = nil)
    return if register.blank?
    namnda, ovriga = register.values.partition{|sak| text.present? && self.namns?(sak.name, text)}
    [[namnda, "#{namn} i händelserna"], [ovriga, (namnda.present? ? "Fler #{namn.downcase} i bakgrunden" : namn)]].each do |saker, titel|
      next if saker.blank?
      puts
      puts
      self.rubrik(titel)
      if forklaring
        puts Utskrift.radbryt(forklaring)
        puts
        forklaring = nil
      end
      saker.each_with_index do |sak, i|
        puts if i > 0
        puts sak.to_s
      end
    end
  end
  
  # Nämns namnet som ett helt ord i texten?
  def namns?(namn, text)
    return text =~ /(\A|[^[:alnum:]])#{Regexp.escape(namn)}(s?)([^[:alnum:]]|\z)/ ? true : false
  end
  
  # Rubrik för en ny del av utskriften
  def rubrik(text)
    puts '=' * RADBREDD
    puts text
    puts '=' * RADBREDD
    puts
  end
end
