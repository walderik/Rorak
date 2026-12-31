# Skriver ut ett scenario som text
class Utskrift
  RADBREDD = 78
  
  def initialize(scenario)
    @scenario = scenario
  end
  
  # Skriv ut ett helt scenario
  def skriv_scenario
    huvud = @scenario.scenarioide
    bi    = @scenario.bihandelse
    huvudtext = @scenario.handelse(huvud).join(' ')
    bitext    = @scenario.handelse(bi).join(' ')
    
    puts
    self.rubrik("Scenario: #{@scenario.handelsenamn(huvud)}", '=')
    puts self.radbryt(huvudtext)
    puts
    self.rubrik("Dessutom: #{@scenario.handelsenamn(bi)}")
    puts self.radbryt(bitext)
    self.skriv_register(huvudtext + ' ' + bitext)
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
      self.rubrik(titel)
      if forklaring
        puts self.radbryt(forklaring)
        puts
        forklaring = nil
      end
      saker.each do |sak|
        puts sak.to_s
        puts
      end
    end
  end
  
  # Nämns namnet som ett helt ord i texten?
  def namns?(namn, text)
    return text =~ /(\A|[^[:alnum:]])#{Regexp.escape(namn)}(s?)([^[:alnum:]]|\z)/ ? true : false
  end
  
  def rubrik(text, tecken = '-')
    puts text
    puts tecken * text.length
  end
  
  # Bryt långa stycken till rader som går att läsa
  def radbryt(text)
    return text.gsub(/ +/, ' ').gsub(/(.{1,#{RADBREDD}})(\s+|\z)/, "\\1\n").strip
  end
end
