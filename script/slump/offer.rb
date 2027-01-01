# Tabell 1 - Offer, och kidnappningen som hör till
class Offer < Tabell
  # Vilken metod som ger offret i en kidnappning. Byt till :offer_tabell för att använda hela tabell 1
  OFFER_METOD = :offer
  
  # Tabell 1 - Kidnappning som sidohändelse. Huvuduppgiften är längre och finns i kidnappning.rb
  def kidnappning
    lines = [self.kidnappningsmening]
    skurk = @scenario.skurk.slumpa
    lines << "Bakom det hela ligger skurken #{skurk.name}"
    lines << "Skurkens tillhåll är #{skurk.tillhall}" if skurk.tillhall.present?
    return lines.map{|line| self.mening(line)} + @scenario.vittne.slumpa(:kidnappning, skurk)
  end
  
  # Offret som text inne i en mening
  def slumpa
    text, singular = self.send(OFFER_METOD)
    return text.sub(/\A(Alla|Allt|Befolkningen|Planeten|Hela) /){|ord| ord.downcase}
  end
  
  def kidnappningsmening
    offer = self.slumpa
    # I hela tabell 1 finns alla sorters offer, så där böjs inte ordet efter offret
    return "Någon har slagit till och kidnappat #{offer}" if OFFER_METOD == :offer_tabell
    
    former = [%w(bortrövad bortrövat bortrövade), %w(kidnappad kidnappat kidnappade), %w(kidnappad kidnappat kidnappade),
              %w(bortförd bortfört bortförda), %w(stulen stulet stulna)].sample
    form   = former[2] if offer =~ /\Aalla /
    form ||= former[1] if offer =~ /\Aallt /
    form ||= former[0]
    return "#{offer} har blivit #{form}"
  end
  
  # Returnerar vad som är offer, om det är en eller flera, vilken sorts offer det är och själva personen, staden eller planeten
  def offer
    rnd = rand(100)
    if rnd < 25
      # Person
      # is_man, is_ond, har_relation, ar_magiker, ar_rymdskurk
      person =  @scenario.ny_person({:is_man => (rand(10)<3), :is_ond => (rand(10)<2), :har_relation => true, 
                                    :typ => 'Samma som personen i gruppen', :skp_bonus => -Person.get_skp})
      return person.name, true, :person, person
    elsif rnd < 50
      # diverse
      stad = RandomName.stad
      return "Hela #{stad} med alla husen", true, :stad, stad if rand(100) < 50
      return "Alla som bor i #{stad}", false, :invanare, stad
    elsif rnd < 80
      # Sak
      planet = @scenario.random_planet
      planet.civilisation ||= @scenario.plats.historie_niva
      planet.attributes << 'Befolkningen saknas'
      return "Befolkningen på planeten #{planet.name}, som är på #{@scenario.plats.niva(planet.civilisation)},", false, :befolkning, planet
    else
      # Sak
      planet = @scenario.ny_planet
      planet_selections = ['Planeten','Allt av värde på planeten','Allt vatten på planeten','Alla fordon på planeten','Alla föräldrar på planeten',"Allt av #{@scenario.rymdraket.material_hard} på planeten"]
      selection = planet_selections.sample
      planet.attributes << selection + ' är borta'
      sort = {'Planeten' => :planet, 'Alla fordon på planeten' => :fordon, 'Alla föräldrar på planeten' => :foraldrar}[selection] || :varde
      return "#{selection} #{planet.name}", true, sort, planet
    end
  end
  
  # Tabell 1 - Offer. Hela tabellen från boken. Den förenklade versionen är offer här ovanför
  def offer_tabell
    rnd = rand(100)
    return self.offerperson('vän till gruppen')                                            if rnd < 3
    return self.offerperson('släkting till någon i gruppen')                               if rnd < 7
    return "befolkningen på planeten #{@scenario.random_planet.name}, som är på #{@scenario.plats.niva}" if rnd < 9
    return "hela staden #{RandomName.stad}, #{%w(med utan).sample} husen"                  if rnd < 10
    return "planeten #{@scenario.random_planet.name}"                                      if rnd < 13
    return "ett solsystem med #{rand(6)+2} planeter, bland annat #{@scenario.random_planet.name}"                                       if rnd < 14
    return @scenario.rymdraket.slumpa                                                      if rnd < 16
    return 'hela gruppen'                                                                  if rnd < 18
    return 'några av gruppen'                                                              if rnd < 20
    return 'gruppens rymdraket'                                                            if rnd < 22
    return 'den viktigaste delen av gruppens utrustning'                                   if rnd < 23
    return self.offerperson('förbipasserande rymdprinsessa')                               if rnd < 26
    return self.offerperson('rymdprinsessa i närheten')                                    if rnd < 28
    return self.offerperson("viktig #{@scenario.upptackt.vetenskapsman}")                  if rnd < 31
    return "en rymdlyxkryssare (#{@scenario.rymdraket.slumpa})"                            if rnd < 32
    return "gruppens maskot (#{@scenario.djur.mamalian(true)})"                            if rnd < 33
    return self.offerperson("makthavare: #{self.ledare}")                                  if rnd < 36
    return self.offerperson('förbipasserande')                                             if rnd < 37
    return self.offerperson("dold ledare: #{self.ledare}")                                 if rnd < 38
    return "den kända brottslingen #{@scenario.skurk.slumpa.name}"                         if rnd < 40
    return @scenario.djur.slumpa(false)                                                    if rnd < 41
    return @scenario.naturkatastrof.massoffer                                              if rnd < 43
    return self.offerperson("musiker (#{@scenario.musik.slumpa})")                         if rnd < 44
    return @scenario.brott.annat_mal                                                       if rnd < 45
    return self.offerperson("magiker (#{@scenario.magi.slumpa(true)})")                    if rnd < 46
    return "#{rand(100)+2} #{@scenario.soldater.slumpa}"                                   if rnd < 47
    return "parterna i ett krig #{@scenario.plats.var_utomhus}"                                                         if rnd < 48
    return "#{(rand(20)+1)*(rand(100)+1)} utövare av #{@scenario.idrott.slumpa}"           if rnd < 49
    return "den onda konungen #{@scenario.ny_person(:is_ond => true, :yrke => 'ond konung', :onda_egenskaper => rand(2)+1).name}" if rnd < 50
    return "en varelse av rasen #{@scenario.random_ras(nil, false).name}"                                   if rnd < 55
    return "#{rand(100)+1} stycken #{@scenario.random_ras(nil, false).name}"               if rnd < 56
    return self.offerperson("person från #{@scenario.plats.land_el_planet}")               if rnd < 57
    return self.offerperson("snål #{self.ledare}")                                         if rnd < 58
    return HimlaKropp.random(@scenario)                                                    if rnd < 60
    return self.offerperson("rik arvtagare till en #{self.ledare}")                        if rnd < 61
    return self.offerperson('före detta rymdhjälte')                                       if rnd < 62
    return self.offerperson("deprimerad mutant som kan #{@scenario.mutation.mutera}")      if rnd < 63
    return self.offerperson("gift med en #{self.ledare}")                                  if rnd < 64
    return self.offerperson("barn till en #{self.ledare}")                                 if rnd < 65
    return self.offerperson("släkting till en #{self.ledare}")                             if rnd < 66
    return self.offerperson('filmstjärna')                                                 if rnd < 67
    return self.offerperson("idrottsstjärna (#{@scenario.idrott.slumpa})")                 if rnd < 68
    return self.offerperson("berömd musiker (#{@scenario.musik.slumpa})")                  if rnd < 69
    return self.offerperson('viktig konstnär')                                             if rnd < 70
    return self.offerperson('omätligt rik magnat')                                         if rnd < 71
    return self.offerperson("ägare till en värdefull sak: #{@scenario.sak.slumpa(false)}") if rnd < 72
    return self.offerperson('budbärare')                                                   if rnd < 73
    return self.offerperson('fackföreningsledare')                                         if rnd < 74
    return self.offerperson("diplomat från #{@scenario.plats.land_el_planet}")             if rnd < 75
    return self.offerperson('journalist')                                                  if rnd < 76
    return self.offerperson("tjallare som har tjallat på skurken #{@scenario.skurk.slumpa.name}") if rnd < 77
    return self.offerperson("underbarn (#{@scenario.upptackt.vetenskapsman})")             if rnd < 78
    return self.offerperson("fanatisk #{@scenario.upptackt.vetenskapsman}")                if rnd < 80
    return self.offerperson("#{@scenario.upptackt.vetenskapsman} på nyckelposition i regeringen #{@scenario.plats.i(@scenario.plats.land)}") if rnd < 81
    return self.offerperson(Tabell.med_adjektiv('otroligt rik', @scenario.upptackt.persontyp))                if rnd < 82
    return self.offerperson(Tabell.med_adjektiv('rik', @scenario.upptackt.persontyp))                         if rnd < 83
    return self.offerperson("vanlig människa: #{@scenario.upptackt.persontyp}")            if rnd < 84
    return "en missförstådd övernaturlig varelse (#{@scenario.overnaturligt.monstertyp})"  if rnd < 85
    return "en vänlig övernaturlig varelse (#{@scenario.overnaturligt.monstertyp})"        if rnd < 86
    return "en stormrik övernaturlig varelse (#{@scenario.overnaturligt.monstertyp})"      if rnd < 87
    return self.offerperson("barn som kan #{@scenario.psi.flera(3)}")                      if rnd < 89
    return self.offerperson("#{Tabell.med_adjektiv('rik', @scenario.upptackt.persontyp)} som kan #{@scenario.psi.slumpa}") if rnd < 90
    return self.offerperson("#{@scenario.upptackt.persontyp}, strålskadad av #{@scenario.stralar.slumpa}") if rnd < 91
    return "en skolklass med #{rand(10)+rand(10)+2} barn från #{RandomName.stad}"                                  if rnd < 93
    return self.offerperson('rymdprinsessas närmaste väninna')                             if rnd < 94
    return self.offerperson("mystiker från #{@scenario.plats.mytisk_plats}")               if rnd < 95
    return self.offerperson("#{self.ledare} på den mytiska platsen #{@scenario.plats.mytisk_plats}") if rnd < 96
    return self.offerperson("#{@scenario.upptackt.persontyp} från #{@scenario.plats.mystiskt_land}") if rnd < 97
    return self.offerperson("invandrare från #{@scenario.plats.land_el_planet}")           if rnd < 98
    return self.offerperson('otroligt vis person som annars brukar sitta på ett berg')     if rnd < 99
    return 'en elektronhjärna'
  end
  
  # Skapar en person som är offer och returnerar namn och roll som text
  def offerperson(roll)
    person = @scenario.ny_person(:is_man => (rand(10)<3), :is_ond => false, :yrke => roll)
    return "#{person.name} (#{roll})"
  end
  
  # Tabell 1.3 - Ledare. Bara typen av ledare, använd ny_ledare för en hel person
  def ledare
    rnd = rand(100)
    return 'religiös ledare'                                                       if rnd < 3
    return 'demokratisk ledare'                                                    if rnd < 6
    return 'karismatisk ledare'                                                    if rnd < 8
    return 'diktator'                                                              if rnd < 11
    return 'president'                                                             if rnd < 14
    return 'aristokrat'                                                            if rnd < 16
    return "militär ledare för #{@scenario.soldater.slumpa}"                       if rnd < 18
    return 'ledare över andra ledare'                                              if rnd < 20
    return 'patriark'                                                              if rnd < 23
    return 'matriarkalisk ledare'                                                  if rnd < 25
    return 'hemlig ledare'                                                         if rnd < 28
    return "sektledare för en sekt som dyrkar #{@scenario.overnaturligt.gudanamn}" if rnd < 31
    return 'brottsledare'                                                          if rnd < 34
    return "musikalisk ledare (#{@scenario.musik.slumpa})"                         if rnd < 36
    return "magikerledare (#{@scenario.magi.slumpa(true)})"                        if rnd < 38
    return "utomjordisk ledare för rasen #{@scenario.random_ras(nil, false).name}" if rnd < 41
    return "idrottsledare (#{@scenario.idrott.slumpa})"                            if rnd < 43
    return "mutantledare som kan #{@scenario.mutation.mutera}"                     if rnd < 46
    return 'ekonomisk ledare'                                                      if rnd < 49
    return 'mediamogul'                                                            if rnd < 52
    return 'monsterledare'                                                         if rnd < 55
    return "PSI-härskare som kan #{@scenario.psi.flera(rand(3)+2)}"                if rnd < 57
    return "maktgalen vetenskapsman som lyckats komma till makten (#{@scenario.upptackt.vetenskapsman})" if rnd < 59
    return "mystisk ledare från #{@scenario.plats.mystiskt_land}"                  if rnd < 62
    return "vetenskaplig ledare (#{@scenario.upptackt.vetenskapsman})"             if rnd < 64
    return 'rättvis ledare med ett förflutet som rymdhjälte'                       if rnd < 67
    return 'vis gammal ledare'                                                     if rnd < 69
    return 'skådespelare som är dum men ypperlig på att tala inför folkmassor'     if rnd < 72
    return 'hemlig medlem av Rymdilluminati'                                       if rnd < 75
    return 'försäljartyp som kommit upp sig'                                       if rnd < 78
    return "general över #{@scenario.soldater.slumpa}"                             if rnd < 80
    return "amiral i #{@scenario.soldater.flotta}"                                 if rnd < 82
    return "stor sportstjärna som charmat massorna (#{@scenario.idrott.slumpa})"   if rnd < 84
    return 'känd filantrop'                                                        if rnd < 86
    return "stor magiker (#{@scenario.magi.slumpa(true)}) i #{%w(det_ondas det_godas).sample.tr('_',' ')} tjänst" if rnd < 88
    return "politiker mutad av skurken #{@scenario.skurk.slumpa.name}"             if rnd < 90
    return 'genomhederlig och älskad politiker'                                    if rnd < 92
    return "utlänning från #{@scenario.plats.land}"                                if rnd < 94
    return 'adelsman'                                                              if rnd < 96
    return 'monark med långt vitt skägg'                                           if rnd < 98
    return 'förklädd android'
  end
  
  # Skapar en person som är ledare
  def ny_ledare(options=Hash.new)
    return @scenario.ny_person((options || Hash.new).merge({:yrke => self.ledare}))
  end
end
