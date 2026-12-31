# Tabell 0 - Hela scenariot, med en huvudhändelse, en bihändelse och alla som är inblandade
module HelaScenariot
  
  # Vilken metod som ger offret i en kidnappning. Byt till :offer_tabell för att använda hela tabell 1
  OFFER_METOD = :offer
  
  RADBREDD = 78
  
  # Tabell 0.1 - Scenarioidé
  # Boken har 15 både på Kidnappning och Invasion. Här hör 15 till Kidnappning.
  def scenarioide
    rnd = rand(100)
    return :kidnappning    if rnd < 15
    return :invasion       if rnd < 30
    return :krig           if rnd < 45
    return :naturkatastrof if rnd < 55
    return :upptackt       if rnd < 60
    return :brott          if rnd < 75
    return :falla          if rnd < 80
    return :olycka         if rnd < 85
    return :overnaturligt  if rnd < 95
    return :annan_handelse
  end
  
  # Tabell 0.2 - Bihändelse
  def bihandelse
    rnd = rand(100)
    return :kidnappning    if rnd < 10
    return :invasion       if rnd < 15
    return :krig           if rnd < 20
    return :naturkatastrof if rnd < 30
    return :upptackt       if rnd < 45
    return :brott          if rnd < 55
    return :falla          if rnd < 70
    return :olycka         if rnd < 80
    return :overnaturligt  if rnd < 90
    return :annan_handelse
  end
  
  # Namnet på en händelse, för rubriker
  def handelsenamn(handelse)
    return {:kidnappning => 'Kidnappning', :invasion => 'Invasion', :krig => 'Krig', :naturkatastrof => 'Naturkatastrof',
            :upptackt => 'Upptäckt', :brott => 'Brott', :falla => 'Fälla', :olycka => 'Olycka',
            :overnaturligt => 'Övernaturligt', :annan_handelse => 'Annan händelse'}[handelse]
  end
  
  # En händelse som en kort text, för de rader i andra tabeller som hänvisar till tabell 0.1 eller 0.2
  def handelse_text(handelse)
    case handelse
    when :kidnappning    then "kidnappning av #{self.offer_text}"
    when :invasion       then "invasion av #{self.invasionsstyrka.chomp(',')}"
    when :krig           then "krig mellan två parter, eftersom #{self.krigsorsak_text}"
    when :naturkatastrof then self.katastroftyp.chomp('.')
    when :upptackt       then self.upptackt_text
    when :brott          then "ett brott: #{self.brott_text}"
    when :falla          then "en fälla: #{self.falla_text}"
    when :olycka         then "en #{self.olycksskala}"
    when :overnaturligt  then self.overnaturligt_text
    else                      self.annan_handelse_text
    end
  end
  
  # Tabell 1 - Kidnappning
  def kidnappning
    lines = [self.kidnappningsmening]
    skurk = self.ny_skurk
    lines << "Bakom det hela ligger skurken #{skurk.name}"
    lines << "Skurkens tillhåll är #{skurk.tillhall}" if skurk.tillhall.present?
    return lines.map{|line| self.mening(line)}
  end
  
  # Offret som text inne i en mening
  def offer_text
    text, singular = self.send(OFFER_METOD)
    return text.sub(/\A(Alla|Allt|Befolkningen|Planeten) /){|ord| ord.downcase}
  end
  
  def kidnappningsmening
    offer = self.offer_text
    # I hela tabell 1 finns alla sorters offer, så där böjs inte ordet efter offret
    return "Någon har slagit till och kidnappat #{offer}" if OFFER_METOD == :offer_tabell
    
    former = [%w(bortrövad bortrövat bortrövade), %w(kidnappad kidnappat kidnappade), %w(kidnappad kidnappat kidnappade),
              %w(bortförd bortfört bortförda), %w(stulen stulet stulna)].sample
    form   = former[2] if offer =~ /\Aalla /
    form ||= former[1] if offer =~ /\Aallt /
    form ||= former[0]
    return "#{offer} har blivit #{form}"
  end
  
  # Skriv ut ett helt scenario
  def skriv_scenario
    huvud = self.scenarioide
    bi    = self.bihandelse
    huvudtext = self.send(huvud).join(' ')
    bitext    = self.send(bi).join(' ')
    
    puts
    self.rubrik("Scenario: #{self.handelsenamn(huvud)}", '=')
    puts self.radbryt(huvudtext)
    puts
    self.rubrik("Dessutom: #{self.handelsenamn(bi)}")
    puts self.radbryt(bitext)
    self.skriv_register(huvudtext + ' ' + bitext)
  end
  
  # Skriv ut alla personer, planeter och raser. De som nämns i texten kommer först
  def skriv_register(text = nil)
    self.skriv_grupp('Personer', @npcer, text)
    self.skriv_grupp('Planeter', @planets, text,
      'Observera att en befolkning på en planet kan ha en annan nivå av civilisation än resten av rasen. ' +
      'Det gäller speciellt människor som har spritt sig mycket genom årtusendena.')
    self.skriv_grupp('Raser', @raser, text)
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
