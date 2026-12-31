# Händelserna i tabell 2 till 10
# Metoder som heter något med _text, och invasionsstyrka, ger en kort text som går att använda mitt i en mening.
# Metoderna invasion, krig, naturkatastrof, upptackt, brott, falla, olycka, overnaturligt och annan_handelse
# slår alla tabeller som hör till och returnerar en lista med färdiga meningar.
module Handelser
  
  # Gör en text till en mening med stor bokstav och punkt
  def mening(text)
    # Texter som börjar med stor bokstav i sina egna tabeller får liten bokstav mitt i meningen
    text = text.gsub(/ (är|i|vid|mot|på|av|från|och|rasen|hos) (En|Ett|Människor|Robotar|Maskiner|Magiker|Övernaturliga|Rymdmonsterrasen|Rymdskurken|Rymdskurkarna|Förklädda) /){|ord| ord.downcase}
    text = text.strip.sub(/\A./){|c| c.upcase}
    return text =~ /[.!?]\z/ ? text : text + '.'
  end
  
  # Skapar en person med en roll och returnerar namn och roll som text
  def roll(roll)
    return "#{self.ny_person(:yrke => roll).name} (#{roll})"
  end
  
  # Tabell 2 - Invasion
  def invasion
    lines = ["#{self.invasionsstyrka} invaderar", "Platsen är #{self.plats}"]
    lines << "De kommer i #{Rymdraket.new(self)}" if rand(100) < 50
    return lines.map{|line| self.mening(line)}
  end
  
  # Tabell 2 - Invasion. Bara de som invaderar
  def invasionsstyrka
    rnd = rand(100)
    return 'Galactic Overlord'                                                if rnd < 2
    return "hyperintelligenta varelser från forntiden av rasen #{self.random_ras(nil, false).name}" if rnd < 4
    return 'flygande tefat'                                                   if rnd < 6
    return "infiltrerande #{self.random_ras(nil, false).name}, som just har upptäckts," if rnd < 8
    return "en armé av #{self.random_ras(nil, false).name}"                   if rnd < 10
    return "den ensamma skurken #{self.ny_skurk.name}"                        if rnd < 12
    return "#{self.livsaskadning(false)} rymdgräshoppor"                      if rnd < 14
    return 'maskiner i rymdraketer'                                           if rnd < 16
    return "#{self.livsaskadning(false)} byråkrater"                          if rnd < 18
    return 'ett multistellärt bolag'                                          if rnd < 20
    return 'slavhandlare i skabbiga rymdraketer'                              if rnd < 22
    return "en fientlig nation (#{self.land})"                                if rnd < 24
    return "turister från planeten #{self.random_planet.name}"                if rnd < 26
    return "ett fientligt imperium (#{self.land})"                            if rnd < 28
    return "#{self.livsaskadning(false)} religiösa fanatiker"                 if rnd < 30
    return "den överbefolkade rasen #{self.random_ras(nil, false).name}"      if rnd < 32
    return "hungriga och främmande #{self.djur(false)}"                       if rnd < 34
    return "förrymda fångar i stulna rymdraketer, ledda av #{self.ny_skurk.name}," if rnd < 36
    return 'undanträngda urinnevånare'                                        if rnd < 38
    return "magiker med #{self.magityp(true)}"                                if rnd < 40
    return 'växtvarelser som odlar nya människor som pumpor'                  if rnd < 42
    return "zombier styrda av #{self.ny_skurk.name}"                          if rnd < 44
    return "#{self.livsaskadning(false)} mutanter som kan #{self.mutera}"     if rnd < 46
    return "#{self.livsaskadning(false)} kvinnor i fantastiska rymdskepp"     if rnd < 48
    return "planeten #{self.random_planet.name}"                              if rnd < 50
    return "en förtryckt minoritet från planeten #{self.random_planet.name}"  if rnd < 52
    return "idrottsfanatiker (#{self.idrott}) i grälla rymdskepp"             if rnd < 54
    return 'bombkastare'                                                      if rnd < 56
    return "vilseledda #{self.random_ras(nil, false).name}, styrda av rymdskurken #{self.ny_rymdskurk.name}," if rnd < 58
    return "drogomtöcknade ekobrottslingar i frätande, dolda raketer, ledda av #{self.ny_skurk.name}," if rnd < 60
    return "djurvarelser (#{self.mamalian(false)})"                           if rnd < 62
    return "nationalister från #{self.land} i fina rymdraketer"               if rnd < 64
    return 'Rymdilluminati'                                                   if rnd < 66
    return "en #{self.ledare} med sitt personliga livgarde"                   if rnd < 68
    return "skuggor ur det förflutna (#{self.historie_niva}-nivå)"            if rnd < 70
    return 'onda kopior av gruppen'                                           if rnd < 72
    return "lönnmördare utsända av den listiga brottslingen #{self.ny_skurk.name}" if rnd < 74
    return "tidsresenärer från #{self.historie_niva}-nivå"                    if rnd < 76
    return 'anarkister i svarta rymdraketer'                                  if rnd < 78
    return "sinneslösa marknadsförare som säljer #{self.sak(false)}"          if rnd < 80
    return "en #{self.livsaskadning} korstågsarmé av typen #{self.parttyp}, utrustad med #{self.krigsmateriel}," if rnd < 82
    return "#{rand(10)+1} övernaturliga varelser (#{self.monstertyp}) i en helt otrolig rymdraket" if rnd < 84
    return "#{rand(6)+1} olika övernaturliga varelser från magidimensionen, bland annat #{self.monstertyp}," if rnd < 86
    return "#{rand(20)+1} övernaturliga varelser (#{self.monstertyp}) som kräver sin rätt att existera" if rnd < 88
    return "#{self.livsaskadning(false)} jätteinsekter (#{self.insekt(false)}) i många exakt lika rymdraketer" if rnd < 90
    return "en PSI-kunnig ras som kan #{self.psi_egenskaper(rand(2)+1)}"      if rnd < 92
    return "en armé från #{self.mystiskt_land}, utrustad med #{self.krigsmateriel}," if rnd < 94
    return "folk från planeten #{self.random_planet.name}, som behöver göra sig av med sitt sopberg," if rnd < 96
    return "människojägare av rasen #{self.random_ras(nil, false).name}"      if rnd < 98
    return "människor från planeten #{self.random_planet.name}, som har blivit kannibaler,"
  end
  
  # Tabell 3 - Krig
  def krig
    return Krig.new(self).to_meningar
  end
  
  # Tabell 4 - Naturkatastrof
  def naturkatastrof
    return [self.mening(self.katastroftyp), self.mening("Anledningen: #{self.elandesanledning}")]
  end
  
  # Tabell 5 - Upptäckter
  def upptackt
    return [self.mening(self.upptackt_text), self.mening("Platsen är #{self.plats}"), self.mening("Omgivningens reaktion är #{self.reaktion}")]
  end
  
  # Tabell 5 - Upptäckter. Bara själva upptäckten
  def upptackt_text
    rnd = rand(100)
    return "en glömd civilisation av rasen #{self.random_ras(nil, false).name} på #{self.historie_niva}-nivå upptäcks av #{self.roll(self.vetenskapsman)}" if rnd < 2
    return "ett ont rymdmonster av rasen #{self.random_ras(nil, false).name} upptäcks av #{self.roll(self.persontyp)}" if rnd < 4
    return "den okända planeten #{self.random_planet.name} hittas av hobbyforskaren #{self.roll(self.vetenskapsman)}" if rnd < 6
    return "en ny naturlag hittas av #{self.roll(self.vetenskapsman)}"        if rnd < 7
    return "en ny maträtt uppfinns av den tjocka #{self.roll(self.persontyp)}" if rnd < 8
    return "en komplott mot #{self.offer_tabell} upptäcks av #{self.roll(self.persontyp)}" if rnd < 10
    return "en ny djurart, som liknar #{self.djur(false)}, siktas av #{self.roll(self.persontyp)}" if rnd < 12
    return "en otillåten ekonomisk transaktion av #{self.ny_skurk.name} upptäcks av #{self.roll(self.persontyp)}" if rnd < 13
    return "rymdskurken #{self.ny_rymdskurk.name} hittas av #{self.roll(self.persontyp)}" if rnd < 15
    return "en vidrig hemlighet avslöjas av #{self.roll(self.persontyp)}"     if rnd < 16
    return "spår efter ett brott (#{self.brott_text}) hittas av #{self.roll(self.persontyp)}" if rnd < 18
    return "spår av en tidsvikning till #{self.historie_niva}-nivå hittas av #{self.roll(self.vetenskapsman)}" if rnd < 19
    return "den försvunna rymdprinsessan #{self.ny_person(:is_man => false, :is_ond => false, :yrke => 'rymdprinsessa').name} hittas av #{self.roll(self.persontyp)}" if rnd < 21
    return "en släkting till någon i gruppen hittas av #{self.roll(self.persontyp)}" if rnd < 22
    return "en vetenskaplig uppfinning görs av #{self.roll(self.vetenskapsman)}" if rnd < 24
    return "en #{self.ledare}, som har flytt från sitt folk, hittas av den nyhetsläsande #{self.roll(self.persontyp)}" if rnd < 25
    return "en slavhandlare avslöjas av #{self.roll(self.persontyp)}"         if rnd < 26
    return "en regeringsskandal upptäcks av den radiolyssnande #{self.roll(self.persontyp)}" if rnd < 28
    return "Gnab Gib hittas av #{self.roll(self.vetenskapsman)}"              if rnd < 29
    return "en stålråtta avslöjas av den observanta #{self.roll(self.persontyp)}" if rnd < 30
    return "en rymdpunkare siktas av den skrämda #{self.roll(self.persontyp)}" if rnd < 31
    return "den rymdfarande rasen #{self.random_ras(nil, false).name} upptäcks av #{self.roll(self.persontyp)}" if rnd < 35
    return "en havererad rymdraket (#{Rymdraket.new(self)}) siktas av #{self.roll(self.persontyp)}" if rnd < 37
    return "skurken #{self.ny_skurk.name} avslöjas av #{self.roll(self.persontyp)}" if rnd < 39
    return "#{rand(5)+2} skurkar, ledda av #{self.ny_skurk.name}, avslöjas av det modiga vittnet #{self.roll(self.persontyp)}" if rnd < 40
    return "en mystisk kemikalie uppfinns av #{self.roll(self.vetenskapsman)}" if rnd < 41
    return "en hotande virusinfektion isoleras av #{self.roll(self.vetenskapsman)}" if rnd < 42
    return "spår av ett gammalt krig hittas av den historiekunniga #{self.roll(self.persontyp)}" if rnd < 43
    return "resterna av en utdöd civilisation på #{self.historie_niva}-nivå hittas av #{self.roll(self.persontyp)}" if rnd < 44
    return "en polymorf mask hittas av #{self.roll(self.vetenskapsman)}"      if rnd < 45
    return "en magisk symbol för #{self.magityp(true)} hittas av #{self.roll(self.persontyp)}" if rnd < 47
    return "en rymdvirvel hittas av #{self.roll(self.vetenskapsman)}"         if rnd < 48
    return "en ny bionisk sak (#{self.bionisk_sak}) uppfinns av #{self.roll(self.persontyp)}" if rnd < 49
    return "en meteor av #{self.material_hard} siktas av #{self.roll(self.persontyp)}" if rnd < 50
    return "universums centrum hittas av #{self.roll(self.vetenskapsman)}"    if rnd < 52
    return "en ny musikstil (#{self.musik}) upptäcks av den musikaliska #{self.roll(self.persontyp)}" if rnd < 53
    return "en mutant som kan #{self.mutera} upptäcks av #{self.roll(self.persontyp)}" if rnd < 55
    return "en ny färg uppfinns av #{self.roll(self.vetenskapsman)}"          if rnd < 56
    return "frusen tid upptäcks av #{self.roll(self.persontyp)}"              if rnd < 57
    return "hexaheptaedrar uppfinns av #{self.roll(self.vetenskapsman)}"      if rnd < 58
    return "en revolutionerande ny version av en sak (#{self.sak(false)}) uppfinns av #{self.roll(self.persontyp)}" if rnd < 60
    return "en sak som har fått liv (#{self.sak(false)}) upptäcks av #{self.roll(self.persontyp)}" if rnd < 62
    return "en gömd vulkan upptäcks av #{self.roll(self.persontyp)}"          if rnd < 63
    return "ett urtidsdjur (#{self.urtidsdjur(true)}) hittas av den kringresande #{self.roll(self.persontyp)}" if rnd < 65
    return "ett lager med #{self.krigsmateriel}, som skurken #{self.ny_skurk.name} har gömt, upptäcks av den modiga #{self.roll(self.persontyp)}" if rnd < 67
    return "ett farligt lager med #{self.krigsmateriel}, som tillhör en #{self.ledare}, upptäcks av den modiga #{self.roll(self.persontyp)}" if rnd < 68
    return "strålning (#{self.ray}) som får folk att #{self.mutera} upptäcks av #{self.roll(self.vetenskapsman)}" if rnd < 70
    return "robotskrot som vaknar till liv upptäcks av #{self.roll(self.persontyp)}" if rnd < 71
    return "en himlakropp ur bana (#{HimlaKropp.random(self)}) siktas av amatörastronomen #{self.roll(self.persontyp)}" if rnd < 75
    return "livets vatten hittas av #{self.roll(self.vetenskapsman)}"         if rnd < 76
    return "en övernaturlig varelse (#{self.monstertyp}) siktas av #{self.roll(self.persontyp)}" if rnd < 78
    return "en övernaturlig varelse (#{self.monstertyp}) skapas av #{self.roll(self.vetenskapsman)}" if rnd < 80
    return "en ond övernaturlig varelse (#{self.monstertyp}), som utger sig för att vara #{self.roll(self.persontyp)}, avslöjas av #{self.roll(self.ledare)}" if rnd < 81
    return "en övernaturlig händelse avslöjas av den ockult intresserade #{self.roll(self.persontyp)}" if rnd < 85
    return "nyckeln till #{self.mystiskt_land} hittas av #{self.roll(self.persontyp)}" if rnd < 86
    return "en PSI-förstärkare (#{self.psi_egenskap}) hittas av en slump av #{self.roll(self.vetenskapsman)}" if rnd < 87
    return "en brunn vars vatten ger PSI-egenskapen '#{self.psi_egenskap}' hittas av #{self.roll(self.vetenskapsman)}" if rnd < 88
    return "elefanternas kyrkogård hittas av den kringresande #{self.roll(self.vetenskapsman)}" if rnd < 90
    return "ett uråldrigt mystiskt byggnadsverk hittas av den kringresande #{self.roll(self.vetenskapsman)}" if rnd < 92
    return "vindarnas ursprung hittas av den bergsbestigande #{self.roll(self.persontyp)}" if rnd < 93
    return "naturförstöring orsakad av skurken #{self.ny_skurk.name} upptäcks av den ekologiskt sinnade #{self.roll(self.persontyp)}" if rnd < 94
    return "domens dag (#{self.domedagsmetod.downcase}) förutsägs av en #{self.livsaskadning} religiös fanatiker" if rnd < 95
    return "domens dag (#{self.domedagsmetod.downcase}) förutsägs av #{self.roll(self.persontyp)}" if rnd < 96
    return "den mytiska platsen #{self.mytisk_plats} hittas av en ren slump av den fattiga #{self.roll(self.persontyp)}" if rnd < 98
    return "livets mening (#{self.livets_mening}) hittas av #{self.roll(self.persontyp)}, helt utan ambitioner i den riktningen" if rnd < 99
    return "en möjlighet att spara tid upptäcks av den ekonomiskt intresserade #{self.roll(self.persontyp)}"
  end
  
  # Tabell 6 - Brott
  def brott
    typ, har_skurk = self.brottstyp
    lines = ["Ett brott har begåtts: #{typ}", "Offret är #{self.offer_tabell}"]
    lines << "Bakom brottet ligger skurken #{self.ny_skurk.name}" if har_skurk
    return lines.map{|line| self.mening(line)}
  end
  
  # Bara själva brottet som text
  def brott_text(enkel = false)
    return self.brottstyp(enkel).first
  end
  
  # Tabell 6 - Brott. Returnerar brottet och om det ska finnas en skurk bakom det
  def brottstyp(enkel = false)
    rnd = rand(enkel ? 99 : 100)
    return 'stöld av uran', true if rnd < 3
    return "någon försöker förinta #{self.annat_mal}", true if rnd < 6
    return "stöld av #{self.sak(false)}", true if rnd < 8
    return 'någon bygger dödsstrålevapen', true if rnd < 10
    return 'en massmördare är lös', true if rnd < 13
    return 'intellekttjuvar tar över folks hjärnor', true if rnd < 15
    return 'tankekontroll', true if rnd < 17
    return 'mattjuvar', true if rnd < 20
    return "skuggvarelser från en annan dimension på #{self.historie_niva}-nivå äter upp allt uran", false if rnd < 22
    return "allt möjligt, till exempel #{self.sak(false)}, stjäls och ersätts med hologramkopior", true if rnd < 25
    return 'gruppens viktigaste utrustning stjäls', true if rnd < 28
    return "en tidsresenär från #{self.historie_niva}-nivå gör olagliga tidsförändringar", true if rnd < 31
    return 'någon förbjuder lagar', true if rnd < 33
    return "en tjuvaktig befolkning på #{self.historie_niva}-nivå stjäl av varandra", true if rnd < 35
    return "kleptomaniska #{self.djur(false)} härjar", true if rnd < 38
    return "#{self.random_ras(nil, false).name} stjäl regalier", false if rnd < 40
    return "#{self.random_ras(nil, false).name} stjäl hemliga planer", false if rnd < 43
    return "tjuvaktiga försäljare stjäl en prototyp av #{self.sak(false)}", true if rnd < 46
    return 'konststöld', true if rnd < 49
    return 'mord i ett låst rum', true if rnd < 52
    return "vapensmuggling (#{self.krigsmateriel})", true if rnd < 55
    return "djurstympning av #{self.djur(false)}", true if rnd < 57
    return "lurendrejeri kring en upptäckt: #{self.upptackt_text}", true if rnd < 60
    return 'slavhandel', true if rnd < 63
    return "en hänsynslös marknadsföringskampanj för #{self.sak(false)}", true if rnd < 65
    return 'en falsk religiös ledare lurar folk', true if rnd < 68
    return 'försäljning av ”försäkringar”', true if rnd < 71
    return "hot om brott: #{self.brott_text}", true if rnd < 74
    return 'konstförfalskning', true if rnd < 77
    return "en #{self.vetenskapsman} fuskar till sig forskningsbidrag", true if rnd < 79
    return 'en tidstjuv härjar', true if rnd < 81
    return 'en helig klenod är försvunnen', true if rnd < 83
    return "någon bygger ett ont monster (#{self.monstertyp})", true if rnd < 85
    return "smuggling av #{self.sak(false)}", true if rnd < 87
    return "en övernaturlig varelse (#{self.monstertyp}) används för att stjäla ett magiskt föremål", true if rnd < 89
    return "hot om invasion från #{self.invasionsstyrka.chomp(',')}", true if rnd < 91
    return "illegal användning av PSI-egenskapen '#{self.psi_egenskap}'", true if rnd < 93
    return 'inbrott i ett bankfack', true if rnd < 95
    return "någon bygger en felaktig strålsändare för #{self.ray}", true if rnd < 97
    return 'lönnmord', true if rnd < 98
    return 'förberedelser för en statskupp', true if rnd < 99
    # 1D6+2 olika brott av samma brottsling
    return Array.new(rand(6)+3){ self.brott_text(true) }.uniq.join(' och '), true
  end
  
  # Tabell 7 - Fälla
  def falla
    rnd = rand(100)
    drabbad   = 'rymdhjälten i gruppen med flest Hjältepoäng' if rnd < 70
    drabbad ||= 'någon annan i gruppen'                       if rnd < 90
    drabbad ||= self.roll(self.persontyp)
    return ["Fällan är #{self.falla_text}", "Den drabbar #{drabbad}", "Bakom fällan ligger skurken #{self.ny_skurk.name}",
            "Platsen är #{self.plats}"].map{|line| self.mening(line)}
  end
  
  # Tabell 7 - Fälla. Bara själva fällan
  def falla_text
    rnd = rand(100)
    return "en hel dödsplanet (#{self.random_planet.name})"                   if rnd < 2
    return 'en fallucka'                                                      if rnd < 4
    return 'en singularitetsavskärning'                                       if rnd < 5
    return 'ett svart hål'                                                    if rnd < 7
    return 'en repsnara'                                                      if rnd < 8
    return "en klassisk fälla (#{self.klassisk_falla})"                       if rnd < 18
    return "ett monster av rasen #{self.random_ras(nil, false).name} som lurar gömt" if rnd < 20
    return 'hackande blad'                                                    if rnd < 21
    return "ett saboterat verktyg (#{self.verktyg(false)})"                   if rnd < 23
    return "lönnmördaren #{self.ny_skurk.name}"                               if rnd < 25
    return 'en lönnmördande släkting'                                         if rnd < 26
    return 'en självförstörande rymdraket'                                    if rnd < 27
    return 'en mina'                                                          if rnd < 28
    return 'en förklädd mördarrobot'                                          if rnd < 29
    return "en förgiftad sak (#{self.sak(false)})"                            if rnd < 31
    return "en ovetande beväpnad oskyldig person: #{self.roll(self.persontyp)}" if rnd < 32
    return "en ovetande beväpnad skurk: #{self.ny_skurk.name}"                if rnd < 33
    return 'en ovetande beväpnad släkting till någon i gruppen'               if rnd < 34
    return 'ett virus'                                                        if rnd < 35
    return "ett till synes vänligt djur (#{self.djur(true)})"                 if rnd < 36
    return 'att luften sugs ut'                                               if rnd < 37
    return 'saboterade vapen'                                                 if rnd < 39
    return "en laserskjutande sak (#{self.sak(false)})"                       if rnd < 41
    return "en snurrande sak (#{self.sak(false)})"                            if rnd < 42
    return 'ett trasigt trappsteg'                                            if rnd < 43
    return 'en snubbeltråd'                                                   if rnd < 45
    return 'ett saboterat fordon'                                             if rnd < 47
    return "brinnande #{self.material_hard}"                                  if rnd < 48
    return 'en vän som är en klonad mördare'                                  if rnd < 49
    return 'en vän som är smittad med rymdvirus'                              if rnd < 50
    return 'radioaktivitet'                                                   if rnd < 51
    return 'farligt värmeisoleringsmaterial'                                  if rnd < 52
    return 'en gömd vulkan'                                                   if rnd < 54
    return 'en fallande bomb'                                                 if rnd < 55
    return "en elektriskt ledande sak (#{self.sak(false)})"                   if rnd < 56
    return 'spjut ur marken'                                                  if rnd < 57
    return 'rakblad i maten'                                                  if rnd < 58
    return 'en saboterad rymddräkt'                                           if rnd < 59
    return 'en förstörd styranordning'                                        if rnd < 61
    return "en hallucinogen sak (#{self.sak(false)})"                         if rnd < 62
    return "en förklädd #{self.random_ras(nil, false).name}"                  if rnd < 64
    return "sövande #{self.musik}"                                            if rnd < 66
    return "fallande #{self.djur(false)}"                                     if rnd < 67
    return 'en giftig växt'                                                   if rnd < 68
    return 'saboterade glasögon'                                              if rnd < 69
    return 'värme'                                                            if rnd < 71
    return 'kyla'                                                             if rnd < 73
    return 'stigande vatten'                                                  if rnd < 75
    return 'kvicksand'                                                        if rnd < 76
    return "en exploderande himlakropp (#{HimlaKropp.random(self)})"          if rnd < 77
    return "ett rymdtidshål till #{self.plats}"                               if rnd < 78
    return 'en saboterad tidtabell'                                           if rnd < 79
    return 'hyperinflation'                                                   if rnd < 80
    return 'en lurendrejare'                                                  if rnd < 81
    return 'sol och vårdare'                                                  if rnd < 82
    return 'exploderande uran'                                                if rnd < 83
    return 'segt superlim'                                                    if rnd < 84
    return 'ett impregnerat lakan'                                            if rnd < 85
    return 'en exploderande cigarr'                                           if rnd < 86
    return "en radioaktiv himlakropp (#{HimlaKropp.random(self)})"            if rnd < 87
    return 'väggar som kommer närmare'                                        if rnd < 88
    return "ett rullande, krossande klot av #{self.material_hard}"            if rnd < 89
    return "förgiftad vätska (#{self.material_floating})"                     if rnd < 90
    return 'en tidsbomb'                                                      if rnd < 91
    return "en övernaturlig varelse (#{self.monstertyp}) som lurar gömd"      if rnd < 92
    return "en nedkallad ond gud (#{self.gudanamn})"                          if rnd < 93
    return "en framkallad ond övernaturlig varelse (#{self.monstertyp})"      if rnd < 94
    return "en svällande varelse i ett dryckeskärl (#{self.monstertyp})"      if rnd < 95
    return 'småspik i favoritmaten'                                           if rnd < 96
    return "skållhet vätska (#{self.material_floating})"                      if rnd < 97
    return 'en mördarmeteor'                                                  if rnd < 98
    return 'hypnotiserande televisionsapparater'                              if rnd < 99
    return "livsfarliga dolda strålar (#{self.ray}) från #{self.sak(false)}"
  end
  
  # Tabell 8 - Olyckor
  def olycka
    orsak = self.olycksorsak
    return ["En #{self.olycksskala} har inträffat", "Olyckan är #{self.funktionsprincip}", "Det som påverkas är #{self.drabbat_omrade}",
            (orsak =~ / vill hämnas/ ? "Orsaken är att #{orsak}" : "Orsaken är #{orsak}"), "Den som drabbas är #{self.drabbad}"].map{|line| self.mening(line)}
  end
  
  # Tabell 9 - Övernaturligt
  def overnaturligt
    return [self.overnaturligt_text, "Platsen är #{self.plats}", "Den som upptäcker det är #{self.roll(self.persontyp)}"].map{|line| self.mening(line)}
  end
  
  # Tabell 9 - Övernaturligt. Bara själva händelsen
  def overnaturligt_text
    rnd = rand(100)
    return "en övernaturlig varelse (#{self.monstertyp}) härjar i en småstad i #{self.land}" if rnd < 4
    return "en övernaturlig varelse (#{self.monstertyp}) besätter #{self.roll(self.persontyp)}" if rnd < 8
    return "en sak (#{self.sak(false)}, #{%w(mikroskopisk liten medelstor stor gigantisk).sample}) materialiseras ur intet" if rnd < 11
    return "skuggan av #{self.roll(self.persontyp)} attackerar #{self.offer_tabell}" if rnd < 14
    return "#{self.roll(self.persontyp)} förvandlas till #{self.djur(true)}"  if rnd < 17
    return "#{self.gudanamn} straffar den genomonda skurken #{self.ny_skurk.name}" if rnd < 20
    return "ett monster (#{self.monstertyp}) går till attack"                 if rnd < 24
    return "två monster (#{self.monstertyp} och #{self.monstertyp}) slåss med varandra på en oskyldig plats" if rnd < 28
    return "ett övernaturligt monster (#{self.monstertyp}) ingriper för en av parterna i ett krig" if rnd < 31
    return "okontrollerbara poltergeistfenomen drabbar planeten #{self.random_planet.name}" if rnd < 34
    return "ett monster (#{self.monstertyp}) besätter ledaren #{self.ny_ledare.name}" if rnd < 36
    return "ett monster (#{self.monstertyp}) börjar #{self.mutera.sub(/\A./){|c| c.downcase}}" if rnd < 38
    return "mekaniska och elektriska anordningar blir besatta av monster (#{self.monstertyp})" if rnd < 40
    return "en armé av #{rand(100)+1} monster, bland annat #{self.monstertyp}, försöker ta över platsen" if rnd < 43
    return "ett gäng på #{rand(100)+1} dvärgar underminerar platsen med tunnlar" if rnd < 46
    return "planeten #{self.random_planet.name} blir platt och allt vatten rinner av den" if rnd < 48
    return "#{self.roll(self.persontyp)} får mental kontakt med magiker under jorden, som kan #{self.magityp(true)}" if rnd < 50
    return "föremål (#{self.sak(false)}) börjar levitera"                     if rnd < 52
    return 'hela platsen börjar levitera'                                     if rnd < 54
    return "planeten #{self.random_planet.name} vänds ut och in"              if rnd < 56
    return "helvetets portar öppnas av en magiker med #{self.magityp(true)}"  if rnd < 58
    return "en ond magiker med #{self.magityp(true)} drar ner #{self.gudanamn}s vrede över hela planeten #{self.random_planet.name}" if rnd < 60
    return "en portal för gruppen till en drömvärld, som de måste hitta ut ur. I drömvärlden händer följande: #{self.handelse_text(self.bihandelse)}" if rnd < 62
    return "befolkningen på planeten #{self.random_planet.name} börjar förvandlas till monster (#{self.monstertyp}) av en ond magiker" if rnd < 64
    return 'alla döda på platsen börjar komma till liv'                       if rnd < 68
    return "två gudapanteoner blir arga på varandra och börjar slåss på den oskyldiga planeten #{self.random_planet.name}, eftersom #{self.krigsorsak}" if rnd < 71
    return 'intelligensätande spöken gör folk dumma och äckliga'              if rnd < 74
    return "domens dag börjar, eftersom någon har hädat (#{self.ras})"        if rnd < 77
    return "#{self.roll(self.persontyp)} föder en avkomma till en övernaturlig varelse (#{self.monstertyp})" if rnd < 80
    return "#{self.roll(self.persontyp)} föder ett barn till #{self.gudanamn}" if rnd < 83
    return "ett regn av #{self.material_floating} hotar att dränka platsen"   if rnd < 86
    return "ett regn av lila stenar förvandlar alla de träffar till monster (#{self.monstertyp})" if rnd < 89
    return "#{self.roll(self.persontyp)} får kraftigt ökade PSI-egenskaper (#{self.psi_egenskaper(rand(6)+rand(6)+3)})" if rnd < 92
    return 'mystiska meddelanden förmedlas via nedtrampat gräs'               if rnd < 95
    return "#{self.roll(self.persontyp)} börjar utstråla #{self.ray} under en seans" if rnd < 98
    return "#{self.roll(self.persontyp)} kommer i närheten av en demon och blir ond"
  end
  
  # Tabell 10 - Annan händelse
  def annan_handelse
    return [self.annan_handelse_text, "Situationen är #{self.situation}", "Platsen är #{self.plats}"].map{|line| self.mening(line)}
  end
  
  # Tabell 10 - Annan händelse. Bara själva händelsen
    def annan_handelse_text
    rnd = rand(100)
    return "en revolt mot en #{self.ledare}"                                  if rnd < 1
    return "ett ingripande av en gudomlighet (#{self.gudanamn})"              if rnd < 2
    return "en middag hos #{self.roll(self.persontyp)}"                       if rnd < 3
    return 'byråkratiskt hårklyveri'                                          if rnd < 4
    return "skurken #{self.ny_skurk.name} lurar en av hjältarna till ett nytt jobb som #{self.persontyp}" if rnd < 5
    return "sällskapsresebekymmer (#{self.ras})"                              if rnd < 6
    return "en intervju med #{self.roll(self.persontyp)}"                     if rnd < 7
    return "olympiska spel i #{Array.new(rand(4)+2){ self.idrott }.uniq.join(', ')}" if rnd < 8
    return "gruppen blir anklagad för ett brott (#{self.brott_text}) mot #{self.offer_tabell}" if rnd < 9
    return "en ond hemlighet ur det förflutna för #{self.roll(self.persontyp)}: #{self.brott_text}" if rnd < 10
    return "en i gruppen har en dröm som känns som ett helt äventyr: #{self.handelse_text(self.bihandelse)}" if rnd < 11
    return "gruppen hamnar i en annan dimension, som är som ett annat rollspelssystem. Där händer följande: #{self.handelse_text(self.scenarioide)}" if rnd < 12
    return "mänskligheten ställs inför rätta av den hypermäktiga rasen #{self.random_ras(nil, false).name}" if rnd < 13
    return "gruppen får ett heligt uppdrag från en gud. Det gäller följande: #{self.handelse_text(self.scenarioide)}" if rnd < 14
    return 'gruppen fastnar i ett rekursivt, grovhugget, naturalistiskt och existentialistiskt drama' if rnd < 15
    return "gruppen är med i Dolda kameran, som har iscensatt följande: #{self.handelse_text(self.bihandelse)}" if rnd < 16
    return "gruppen har ekonomiska bekymmer. De kan tjäna pengar på att ta sig an följande: #{self.handelse_text(self.scenarioide)}" if rnd < 17
    return 'gruppen ställs inför ett fruktansvärt val'                        if rnd < 22
    return "gruppen möter #{self.roll(self.persontyp)}, vars känslor (#{self.kanslor}) gäller rasen #{self.random_ras(nil, false).name}" if rnd < 23
    return "gruppen möter #{self.roll(self.persontyp)}, vars känslor (#{self.kanslor}) gäller ett monster (#{self.monstertyp})" if rnd < 24
    return "en musiktävling (#{self.musik}) mellan #{self.land_el_planet} och #{self.land_el_planet}" if rnd < 25
    return "ett bombattentat mot #{self.offer_tabell}"                        if rnd < 26
    return "en turistraket nödlandar vid #{HimlaKropp.random(self)}"          if rnd < 27
    return 'fredssamtal för att avsluta ett krig'                             if rnd < 28
    return "gruppen blir utmanad av #{self.roll(self.persontyp)}"             if rnd < 29
    return 'en solförmörkelse'                                                if rnd < 30
    return "ett kometregn över planeten #{self.random_planet.name}"           if rnd < 31
    return 'någon i gruppen fyller år'                                        if rnd < 32
    return "ledaren för #{self.land}, #{self.ny_ledare(:onda_egenskaper => 1).name}, får en ond egenskap" if rnd < 33
    return "hjältarna tar jobb på en filminspelning för att betala av sina studielån. Filmen handlar om följande: #{self.handelse_text(self.scenarioide)}" if rnd < 34
    return 'rymdraketen invaderas av små, snabbt förökande lämlar'            if rnd < 35
    return 'problem med självutlösande larm'                                  if rnd < 36
    return 'telefonsystemet vägrar koppla rätt'                               if rnd < 37
    return "gruppen sitter fast i en trafikstockning på väg till ett uppdrag. Uppdraget gäller följande: #{self.handelse_text(self.scenarioide)}" if rnd < 38
    return "gruppen hamnar i en annan dimension och måste ta en svår och krokig väg till #{self.mytisk_plats}" if rnd < 39
    return "någon i gruppen är egentligen en ond varelse (#{self.monstertyp}), utan att veta om det" if rnd < 40
    if rnd < 44
      person = self.ny_person(:is_man => false, :yrke => self.persontyp)
      text, sant = self.pastaende
      return "#{person.name} #{text}. Det är #{sant ? 'sant' : 'lögn'}"
    end
    return 'alla blir smittade och förvandlas till varulvar'                  if rnd < 45
    return 'gruppen tvingas flytta sin bas, eftersom de har gjort sig impopulära' if rnd < 46
    return 'alla vapen förklaras olagliga och ska smidas om till plogbillar'  if rnd < 47
    return "vetenskap förklaras vara häxeri, och vetenskapsmän jagas, bland annat #{self.roll(self.vetenskapsman)}" if rnd < 48
    if rnd < 55
      inblandad = self.inblandning
      text = "gruppen gör ett tidshopp till #{self.tidshopp}"
      text += ", där #{inblandad} också är inblandad" if inblandad.present?
      return text
    end
    return 'gruppen förflyttas till en värld som är som en tecknad film'      if rnd < 56
    return 'världens alla hundar kommer fram och vill ha mat av gruppen'      if rnd < 57
    return 'gruppen blir hjärnzappad av en deppstråle'                        if rnd < 58
    return 'Lilith och Babylons sköka bildar ett kvinnosaksförbund som utnämner gruppen till favorithatobjekt' if rnd < 59
    return 'en ekonomisk depression'                                          if rnd < 60
    return 'gruppen hamnar på adresslistan för en massa skräpig reklam'       if rnd < 61
    return "en djurart (#{self.djur(false)}) är utrotningshotad"              if rnd < 62
    return 'en nedläggningshotad cirkus ber gruppen om hjälp med en schysst akt' if rnd < 63
    return 'gruppen hamnar i en tidsloop och möter sig själva, som gör konstiga saker' if rnd < 64
    return 'en universell revisor börjar förklara bort gruppens existens'     if rnd < 65
    return 'ett kosmiskt moln gör alla andra människor minst lika bra som gruppen' if rnd < 66
    return "en person från #{self.tidshopp} har hamnat fel och vill ha hjälp" if rnd < 67
    return 'gruppen fastnar i en stötvis tidssvacka, där de först måste berätta vad de ska göra och sedan inte kan påverka det' if rnd < 68
    return 'ingenting händer, så spela ett annat spel i stället'              if rnd < 69
    return 'en konferens för psykopatiska mördarpatologer'                    if rnd < 70
    if rnd < 71
      namn = Array.new(3){ self.ny_rymdskurk.name }
      return "en konferens för #{rand(10)+rand(10)+rand(10)+rand(10)+4} rymdskurkar, bland annat #{namn.join(', ')}"
    end
    if rnd < 72
      namn = Array.new(3){ self.gudanamn }.uniq
      return "en konferens för #{rand(10)+3} onda gudar, bland annat #{namn.join(' och ')}"
    end
    return 'gruppen åker på en rymdhjältekonferens'                           if rnd < 73
    return 'den heliga Graalen är förlorad'                                   if rnd < 74
    return 'gruppen dras in i det långa sökandet efter den hemliga platsen Agharta' if rnd < 75
    return 'en gud ger gruppen den hemska uppgiften att räkna alla stenar i Wales' if rnd < 76
    return 'gruppen krymper'                                                  if rnd < 77
    return "gruppen upptäcker att hemska saker händer omkring dem, som ingen annan ser: #{self.handelse_text(self.scenarioide)}" if rnd < 83
    return 'hjärnorna hos gruppen börjar mögla, så att alla förlorar en Färdighetspoäng varje halvtimme' if rnd < 84
    return 'gruppen får ett dåligt rykte'                                     if rnd < 85
    return "den gamla skurken #{self.ny_skurk.name} kommer tillbaka till livet och vill hämnas på hjältarna" if rnd < 91
    return "gruppen hittar livets mening (#{self.livets_mening}) och beger sig av #{self.situation} skäl mot #{self.land_el_planet}"
  end
  
end
