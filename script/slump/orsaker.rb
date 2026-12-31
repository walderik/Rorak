# Offer, orsaker och reaktioner
module Orsaker
  
  # Tabell 1 - Offer. Hela tabellen från boken. Den förenklade versionen heter offer och ligger i Scenario
  def offer_tabell
    rnd = rand(100)
    return self.offerperson('vän till gruppen')                               if rnd < 3
    return self.offerperson('släkting till någon i gruppen')                  if rnd < 7
    return "befolkningen på planeten #{self.random_planet.name}, som är på #{self.historie_niva}-nivå" if rnd < 9
    return "hela staden #{RandomName.stad}, #{%w(med utan).sample} husen"     if rnd < 10
    return "planeten #{self.random_planet.name}"                              if rnd < 13
    return "ett solsystem med #{rand(6)+1} planeter"                          if rnd < 14
    return Rymdraket.new(self).to_s                                           if rnd < 16
    return 'hela gruppen'                                                     if rnd < 18
    return 'några av gruppen'                                                 if rnd < 20
    return 'gruppens rymdraket'                                               if rnd < 22
    return 'den viktigaste delen av gruppens utrustning'                      if rnd < 23
    return self.offerperson('förbipasserande rymdprinsessa')                  if rnd < 26
    return self.offerperson('rymdprinsessa i närheten')                       if rnd < 28
    return self.offerperson("viktig #{self.vetenskapsman}")                   if rnd < 31
    return "en rymdlyxkryssare (#{Rymdraket.new(self)})"                      if rnd < 32
    return "gruppens maskot (#{self.mamalian(true)})"                         if rnd < 33
    return self.offerperson("makthavare: #{self.ledare}")                     if rnd < 36
    return self.offerperson('förbipasserande')                                if rnd < 37
    return self.offerperson("dold ledare: #{self.ledare}")                    if rnd < 38
    return "den kända brottslingen #{self.ny_skurk.name}"                     if rnd < 40
    return self.djur(false)                                                   if rnd < 41
    return self.massoffer                                                     if rnd < 43
    return self.offerperson("musiker (#{self.musik})")                        if rnd < 44
    return self.annat_mal                                                     if rnd < 45
    return self.offerperson("magiker (#{self.magityp(true)})")                if rnd < 46
    return "#{rand(100)+1} #{self.soldater}"                                  if rnd < 47
    return 'parterna i ett krig'                                              if rnd < 48
    return "#{(rand(20)+1)*(rand(100)+1)} utövare av #{self.idrott}"          if rnd < 49
    return "den onda konungen #{self.ny_person(:is_ond => true, :yrke => 'ond konung', :onda_egenskaper => rand(2)+1).name}" if rnd < 50
    return "en #{self.random_ras(nil, false).name}"                           if rnd < 55
    return "#{rand(100)+1} stycken #{self.random_ras(nil, false).name}"       if rnd < 56
    return self.offerperson("person från #{self.land_el_planet}")             if rnd < 57
    return self.offerperson("snål #{self.ledare}")                            if rnd < 58
    return HimlaKropp.random(self)                                            if rnd < 60
    return self.offerperson("rik arvtagare till en #{self.ledare}")           if rnd < 61
    return self.offerperson('före detta rymdhjälte')                          if rnd < 62
    return self.offerperson("deprimerad mutant som kan #{self.mutera}")       if rnd < 63
    return self.offerperson("gift med en #{self.ledare}")                     if rnd < 64
    return self.offerperson("barn till en #{self.ledare}")                    if rnd < 65
    return self.offerperson("släkting till en #{self.ledare}")                if rnd < 66
    return self.offerperson('filmstjärna')                                    if rnd < 67
    return self.offerperson("idrottsstjärna (#{self.idrott})")                if rnd < 68
    return self.offerperson("berömd musiker (#{self.musik})")                 if rnd < 69
    return self.offerperson('viktig konstnär')                                if rnd < 70
    return self.offerperson('omätligt rik magnat')                            if rnd < 71
    return self.offerperson("ägare till en värdefull sak: #{self.sak(false)}") if rnd < 72
    return self.offerperson('budbärare')                                      if rnd < 73
    return self.offerperson('fackföreningsledare')                            if rnd < 74
    return self.offerperson("diplomat från #{self.land_el_planet}")           if rnd < 75
    return self.offerperson('journalist')                                     if rnd < 76
    return self.offerperson("tjallare som har tjallat på skurken #{self.ny_skurk.name}") if rnd < 77
    return self.offerperson("underbarn (#{self.vetenskapsman})")              if rnd < 78
    return self.offerperson("fanatisk #{self.vetenskapsman}")                 if rnd < 80
    return self.offerperson("#{self.vetenskapsman} på nyckelposition i regeringen i #{self.land}") if rnd < 81
    return self.offerperson("otroligt rik #{self.persontyp}")                 if rnd < 82
    return self.offerperson("rik #{self.persontyp}")                          if rnd < 83
    return self.offerperson("vanlig människa: #{self.persontyp}")             if rnd < 84
    return "en missförstådd övernaturlig varelse (#{self.monstertyp})"        if rnd < 85
    return "en vänlig övernaturlig varelse (#{self.monstertyp})"              if rnd < 86
    return "en stormrik övernaturlig varelse (#{self.monstertyp})"            if rnd < 87
    return self.offerperson("barn som kan #{self.psi_egenskaper(3)}")         if rnd < 89
    return self.offerperson("rik #{self.persontyp} som kan #{self.psi_egenskap}") if rnd < 90
    return self.offerperson("#{self.persontyp}, strålskadad av #{self.ray}")  if rnd < 91
    return "en skolklass med #{rand(10)+rand(10)+2} barn"                     if rnd < 93
    return self.offerperson('rymdprinsessas närmaste väninna')                if rnd < 94
    return self.offerperson("mystiker från #{self.mytisk_plats}")             if rnd < 95
    return self.offerperson("#{self.ledare} på den mytiska platsen #{self.mytisk_plats}") if rnd < 96
    return self.offerperson("#{self.persontyp} från #{self.mystiskt_land}")   if rnd < 97
    return self.offerperson("invandrare från #{self.land_el_planet}")         if rnd < 98
    return self.offerperson('otroligt vis person som annars brukar sitta på ett berg') if rnd < 99
    return 'en elektronhjärna'
  end
  
  # Skapar en person som är offer och returnerar namn och roll som text
  def offerperson(roll)
    person = self.ny_person(:is_man => (rand(10)<3), :is_ond => false, :yrke => roll)
    return "#{person.name} (#{roll})"
  end
  
  # Tabell 3.3 - Krigsorsaker
  def krigsorsak
    rnd = rand(100)
    return 'parterna gillar inte varandra'                             if rnd < 5
    return "någon utomstående har #{self.elakhet}"                     if rnd < 10
    return 'en släktfejd'                                              if rnd < 15
    return "ett brott: #{self.brott_text}" if rnd < 20
    return "en katastrof har skett: #{self.katastroftyp.chomp('.')}" if rnd < 25
    return 'hungersnöd'                                                if rnd < 30
    return "#{self.ray} som sänds ut av skurken #{self.ny_skurk.name}" if rnd < 35
    return 'parterna vill ha krig'                                     if rnd < 40
    return "en tvist om resultatet i en tävling i #{self.idrott}"      if rnd < 45
    return "någon har hädat mot #{self.gudanamn}"                      if rnd < 54
    return "en av parterna är #{self.nagra_ar}"
  end
  
  # Krigsorsaken som en bisats: 'eftersom ...'
  def krigsorsak_text
    orsak = self.krigsorsak
    return orsak if orsak =~ /\A(parterna|någon|en katastrof|en av parterna)/
    return "det finns #{orsak}" if orsak =~ /\A(ett brott|en släktfejd|en tvist)/
    return "det råder #{orsak}" if orsak == 'hungersnöd'
    return "de påverkas av #{orsak}"
  end
  
  # Tabell 3.3.1 - Elakheter. Texten 'Någon har ...'
  def elakhet
    rnd = rand(100)
    return 'hädat mot dem'                                   if rnd < 13
    return 'lurat dem'                                       if rnd < 26
    return "kidnappat en släkting till deras #{self.ledare}" if rnd < 38
    return "kidnappat #{self.offer_tabell}"                  if rnd < 50
    return 'spelat dem ett spratt'                           if rnd < 62
    return 'retat dem'                                       if rnd < 76
    return 'utfört ett bombattentat mot dem'                 if rnd < 90
    return "hemlig kontakt med den fientliga planeten #{self.random_planet.name}"
  end
  
  # Tabell 4.1.2 - Massoffer
  def massoffer
    rnd = rand(100)
    return 'människorna'                                                      if rnd < 5
    return 'ekologin'                                                         if rnd < 10
    return self.djur(false)                                                   if rnd < 15
    return 'maskiner'                                                         if rnd < 20
    return 'rymdraketer'                                                      if rnd < 25
    return "rasen #{self.random_ras(nil, false).name}"                        if rnd < 30
    return "alla #{%w(kvinnor män).sample}"                                   if rnd < 35
    return self.annat_mal                                                     if rnd < 42
    return "en civilisation på #{self.historie_niva}-nivå"                    if rnd < 46
    return "alla i #{self.land}"                                              if rnd < 51
    return 'alla barn'                                                        if rnd < 55
    return "övernaturliga varelser (#{self.monstertyp})"                      if rnd < 60
    return "en hel grupp ur befolkningen (#{self.persontyp}) vid #{self.plats}" if rnd < 65
    return "alla vid #{self.plats}"
  end
  
  # Tabell 4.2 - Eländesanledning
  # enkel ser till att en kombination av orsaker inte innehåller fler kombinationer
  def elandesanledning(enkel = false)
    rnd = rand(enkel ? 95 : 100)
    return "skurken #{self.ny_skurk(:skp_bonus => 5).name} vill hämnas på #{self.massoffer}" if rnd < 4
    return "skurken #{self.ny_skurk(:skp_bonus => 5).name} utövar utpressning mot #{self.plats}" if rnd < 8
    return "en galen #{self.vetenskapsman} experimenterar"                    if rnd < 14
    return "en PSI-kunnig #{self.persontyp} tappar kontrollen över '#{self.psi_egenskap}'" if rnd < 18
    return "det är inledningen på en invasion av #{self.invasionsstyrka.chomp(',')}" if rnd < 23
    return "det är ett straff från #{self.gudanamn}"                          if rnd < 27
    return 'ett magnetiskt fel i planetkärnan'                                if rnd < 30
    return "den onda och maktgalna magikern #{self.ny_person(:is_ond => true, :ar_magiker => true, :onda_egenskaper => rand(2)+1, :skp_bonus => 5, :yrke => 'maktgalen magiker').name} ligger bakom" if rnd < 34
    return 'kosmiska störningar i rymdtidsväven'                              if rnd < 37
    return "den galna och sjuka ledaren #{self.ny_ledare(:is_ond => true, :onda_egenskaper => rand(3)+1).name} ligger bakom" if rnd < 44
    return "mystiska störningsvibrationer från #{self.mytisk_plats}"          if rnd < 46
    return "den galna och sjuka ledaren #{self.ny_ledare(:is_ond => true, :onda_egenskaper => rand(3)+1).name} förklarar krig" if rnd < 49
    return 'naturen är förgiftad'                                             if rnd < 52
    return "någon vill dölja ett brott: #{self.brott_text}" if rnd < 57
    return "en galen och bitter #{self.vetenskapsman} vill hämnas på #{self.massoffer}" if rnd < 61
    return "en upptäckt avslöjades för tidigt: #{self.upptackt_text}" if rnd < 65
    return 'det är en kedjereaktion på en annan katastrof'                    if rnd < 70
    return "en strålsändare skickar ut #{self.ray}"                           if rnd < 73
    return 'ett uppladdat rymdmoln'                                           if rnd < 75
    return "folket i #{self.mystiskt_land} känner sig hotade och slår tillbaka" if rnd < 78
    return 'störningsvibrationer från ett krig'                               if rnd < 80
    return "#{self.ray} från en supernova"                                    if rnd < 82
    return "rymdskurken #{self.ny_rymdskurk.name} utvidgar sitt territorium"  if rnd < 84
    return "ett arkaiskt katastrofvapen används av misstag av en #{self.persontyp}" if rnd < 86
    return "en genomond mytologisk varelse (#{self.monstertyp}) vill hämnas på #{self.massoffer}" if rnd < 88
    return "någon vill dölja en kidnappning av #{self.offer_text}"                                  if rnd < 90
    return 'ingen vet varför'                                                 if rnd < 95
    # 38-41 1D3+1 orsaker
    return Array.new(rand(3)+2){ self.elandesanledning(true) }.uniq.join(' och dessutom ')
  end
  
  # Tabell 5.3 - Reaktion. Texten 'Reaktionen är ...'
  def reaktion(enkel = false)
    rnd = rand(enkel ? 65 : 100)
    return 'avståndstagande'                               if rnd < 5
    return "känslomässig (#{self.kanslor})"                if rnd < 10
    return 'hyllande'                                      if rnd < 15
    return 'skrämd'                                        if rnd < 20
    return 'panikslagen'                                   if rnd < 25
    return 'ekonomiskt ersättande'                         if rnd < 30
    return "musikaliskt hyllande (#{self.musik})"          if rnd < 35
    return 'straffande'                                    if rnd < 40
    return "fientlig (någon har #{self.elakhet})"          if rnd < 45
    return "religiöst hänförd (#{self.livsaskadning})"     if rnd < 50
    return 'berömmande'                                    if rnd < 55
    return 'nedlåtande'                                    if rnd < 60
    return 'misstrogen, ingen tror på det'                 if rnd < 65
    return "falsk, men verkar vara #{self.reaktion(true)}" if rnd < 70
    return 'obefintlig, eftersom alltihop är en illusion'  if rnd < 75
    return "lidelsefull (#{self.kanslor})"                 if rnd < 80
    return 'anklagande'                                    if rnd < 85
    return 'en mediasensation som ingen riktigt tror på'   if rnd < 90
    return 'vetenskapliga avhandlingar'                    if rnd < 95
    return 'blandad: ' + Array.new(rand(3)+2){ self.reaktion(true) }.uniq.join(', ')
  end
  
  # Tabell 7.1 - Klassisk fälla
  def klassisk_falla
    rnd = rand(100)
    return 'en giftpil'                            if rnd < 7
    return 'giftgas'                               if rnd < 14
    return 'en rullande sten'                      if rnd < 21
    return 'ett ras'                               if rnd < 28
    return "en fallande sak (#{self.sak(false)})"  if rnd < 36
    return 'ett fångstnät'                         if rnd < 43
    return "en hink med #{self.material_floating}" if rnd < 51
    return 'mörker'                                if rnd < 58
    return 'skrattgas'                             if rnd < 65
    return 'fladdermöss'                           if rnd < 72
    return 'en katapult'                           if rnd < 79
    return 'en bomb'                               if rnd < 86
    return 'en fallucka'                           if rnd < 93
    return 'kokande olja'
  end
  
  # Tabell 8.1 - Funktionsprincip. Texten 'Olyckan är ...'
  def funktionsprincip
    rnd = rand(100)
    return 'social'                                 if rnd < 4
    return 'naturlig'                               if rnd < 8
    return "övernaturlig (#{self.monstertyp})"      if rnd < 12
    return 'ekologisk'                              if rnd < 16
    return 'ekonomisk'                              if rnd < 20
    return 'kommunikationsmässig'                   if rnd < 23
    return 'arkitektonisk'                          if rnd < 26
    return 'juridisk'                               if rnd < 29
    return "historisk (#{self.historie_niva}-nivå)" if rnd < 33
    return 'teologisk'                              if rnd < 36
    return 'magnetisk'                              if rnd < 40
    return 'personlig'                              if rnd < 44
    return 'riktad mot gruppen'                     if rnd < 48
    return 'humanistisk'                            if rnd < 51
    return 'genetisk'                               if rnd < 54
    return "musikalisk (#{self.musik})"             if rnd < 57
    return "magisk (#{self.magityp(true)})"         if rnd < 60
    return 'dimensionsskiftande'                    if rnd < 63
    return "idrottslig (#{self.idrott})"            if rnd < 66
    return 'sjukdomsartad'                          if rnd < 70
    return 'moralisk'                               if rnd < 74
    return 'kulinarisk'                             if rnd < 77
    return 'kemisk'                                 if rnd < 80
    return 'styrd av naturlagarna'                  if rnd < 84
    return 'fysisk'                                 if rnd < 88
    return 'förruttnande'                           if rnd < 91
    return 'logisk'                                 if rnd < 95
    return "känslomässig (#{self.kanslor})"         if rnd < 99
    return 'tidsmässig'
  end
  
  # Tabell 8.3 - Drabbat område. Texten 'Det som påverkas är ...'
  def drabbat_omrade
    rnd = rand(100)
    return "en princip (#{self.funktionsprincip})"                     if rnd < 32
    return "en #{self.persontyp}"                                      if rnd < 35
    return 'osteologin'                                                if rnd < 36
    return 'fysiken'                                                   if rnd < 38
    return 'litteraturen'                                              if rnd < 40
    return "förmågan att uppskatta det som är #{self.situation(true)}" if rnd < 42
    return 'förmågan att uppskatta godhet'                             if rnd < 43
    return 'förmågan att samarbeta'                                    if rnd < 45
    return 'förmågan att känna igen saker'                             if rnd < 46
    return 'gudsuppfattningen'                                         if rnd < 47
    return "kroppsdelar (#{self.kroppsdel})"                           if rnd < 54
    return 'spegelbilder'                                              if rnd < 55
    return 'personer'                                                  if rnd < 57
    return 'hus'                                                       if rnd < 59
    return "saker (#{self.sak(false)})"                                if rnd < 61
    return self.djur(false)                                            if rnd < 63
    return self.massoffer                                              if rnd < 69
    return 'sinnesorganen'                                             if rnd < 71
    return 'växtligheten'                                              if rnd < 73
    return 'robotar och androider'                                     if rnd < 75
    return 'sinnesintrycken'                                           if rnd < 77
    return "PSI-förmågan '#{self.psi_egenskap}'"                       if rnd < 79
    return self.ray                                                    if rnd < 80
    return "folks reaktioner, som blir #{self.reaktion}"               if rnd < 82
    return 'legender'                                                  if rnd < 83
    return 'försäkringar'                                              if rnd < 84
    return 'brottsligheten'                                            if rnd < 86
    return 'födan'                                                     if rnd < 88
    return 'intelligensen'                                             if rnd < 90
    return 'uran'                                                      if rnd < 91
    return "ett ämne (#{self.material_hard})"                          if rnd < 93
    return "en vätska (#{self.material_floating})"                     if rnd < 94
    return 'en släkting till någon i gruppen'                          if rnd < 96
    return "ledningen (#{self.ledare})"                                if rnd < 97
    return 'stämningen'                                                if rnd < 99
    return "livets mening (#{self.livets_mening})"
  end
  
  # Tabell 8.4 - Orsak. Texten 'Orsaken är ...'
  def olycksorsak
    rnd = rand(100)
    return "en #{self.persontyp} snubblade"                                   if rnd < 2
    return "ett brott: #{self.brott_text}" if rnd < 5
    return "ett straff för ett brott: #{self.brott_text}" if rnd < 8
    return 'ren otur'                                                         if rnd < 11
    return 'utrotandet av druiderna'                                          if rnd < 13
    return 'norrskenet'                                                       if rnd < 15
    return "mattvävare från #{self.land_el_planet}"                           if rnd < 17
    return "en #{self.persontyp}"                                             if rnd < 20
    return 'tusentals felaktiga små metallsprintar'                           if rnd < 22
    return "en oskyldig demonstrant (#{self.persontyp})"                      if rnd < 23
    return self.elandesanledning                                              if rnd < 26
    return "ett experiment som gått fel för en #{self.vetenskapsman}"         if rnd < 28
    return "ett förälskat monster (#{self.monstertyp})"                       if rnd < 31
    return "ett plötsligt känsloutbrott (#{self.kanslor}) av en #{self.persontyp}" if rnd < 32
    return "en invasion av #{self.invasionsstyrka.chomp(',')}" if rnd < 34
    return 'ett krig'                                                         if rnd < 37
    return 'en kedjereaktion på en annan olycka'                              if rnd < 39
    return "den sadistiska skurken #{self.ny_skurk(:skp_bonus => 10).name}"   if rnd < 41
    return "ett läckage av #{self.ray}"                                       if rnd < 43
    return "en kedjereaktion på en katastrof: #{self.katastroftyp.chomp('.')}" if rnd < 46
    return 'en svart katt'                                                    if rnd < 47
    return "en stege som skurken #{self.ny_skurk.name} ställt ut så att folk går under den" if rnd < 48
    return 'sysslolösa journalister som hittat på alltihop'                   if rnd < 50
    return "den hatiska rymdskurken #{self.ny_rymdskurk.name}"                if rnd < 53
    return "en överreagerande folkmassa (reaktionen var #{self.reaktion})"    if rnd < 55
    return 'en het debatt'                                                    if rnd < 56
    return "önsketänkande av en #{self.persontyp}"                            if rnd < 58
    return 'grundbulten som har lossnat'                                      if rnd < 60
    return 'ett konstruktionsfel'                                             if rnd < 62
    return 'dåligt omdöme'                                                    if rnd < 64
    return 'miljöförstöring'                                                  if rnd < 66
    return "en dåligt planerad diktatur (#{self.ledare})"                     if rnd < 68
    return 'slarv'                                                            if rnd < 70
    return "en ansvarig #{self.persontyp} som somnade"                        if rnd < 72
    return "en #{self.random_ras(nil, false).name} som inte visste bättre"    if rnd < 74
    return 'en liten bristning i verklighetens väv'                           if rnd < 76
    return 'felaktigt handhavande av maskiner'                                if rnd < 78
    return "en överbelastning i en magisk nod (#{self.magityp(true)})"        if rnd < 80
    return "ett regeringsfel (#{self.ledare})"                                if rnd < 82
    return "en förbannelse av ett monster (#{self.monstertyp})"               if rnd < 84
    return 'ungdomars omoraliska leverne'                                     if rnd < 86
    return "att #{self.gudanamn} är orättvis"                                 if rnd < 88
    return "sabotage av skurken #{self.ny_skurk(:skp_bonus => 10).name}"      if rnd < 90
    return 'en sammansmältning med en alternativ verklighet'                  if rnd < 92
    return 'dåligt dokumenterade interplanetariska säkerhetsföreskrifter'     if rnd < 94
    return "utrotandet av en magisk varelse (#{self.monstertyp})"             if rnd < 96
    return 'arvssynden'                                                       if rnd < 98
    return "kosmisk strålning (#{self.ray})"
  end
  
  # Tabell 8.5 - Drabbad. Exakt vem eller vad som drabbas
  def drabbad
    rnd = rand(100)
    return "en #{self.persontyp}"          if rnd < 6
    return self.land_el_planet             if rnd < 12
    return self.plats                      if rnd < 18
    return 'parterna i ett krig'           if rnd < 21
    return Rymdraket.new(self).to_s        if rnd < 27
    return self.ras                        if rnd < 34
    return "skurken #{self.ny_skurk.name}" if rnd < 39
    return 'någon i gruppen'               if rnd < 45
    return self.offer_tabell               if rnd < 49
    return self.massoffer                  if rnd < 95
    return "en liten religiös grupp (#{self.livsaskadning(false)})"
  end
  
  # Tabell 10.3 - Påstående. Returnerar texten 'påstår att hon ...' och om det är sant
  def pastaende
    return "påstår att hon #{self.pastaende_text}", self.sanning?
  end
  
  def pastaende_text
    rnd = rand(100)
    return 'är en försvunnen släkting till någon i gruppen'                   if rnd < 7
    return 'är gift med någon i gruppen, som trodde att hon var död'          if rnd < 14
    return 'har barn med någon i gruppen'                                     if rnd < 21
    return 'är arvsförmedlare'                                                if rnd < 27
    return 'är hjälteagent'                                                   if rnd < 33
    return "har hittat en försvunnen släkting till någon i gruppen vid #{self.plats}" if rnd < 40
    return "är någon i gruppen, reinkarnerad i en ny kropp efter en hemsk händelse (#{self.handelse_text(self.bihandelse)})" if rnd < 46
    return 'är döden, som kommer för att hämta någon i gruppen'               if rnd < 52
    return "är besatt av något ont (#{self.monstertyp})"                      if rnd < 59
    return "kommer från #{self.mytisk_plats} och inte hittar hem"             if rnd < 67
    return 'är dödssjuk och behöver hjälp'                                    if rnd < 74
    return 'vet att hjältarna bara är deltagare i ett spel i en virtuell verklighet, som liknar en dålig SF-roman, och att de måste vakna innan de fastnar för alltid' if rnd < 81
    return 'är Guds ljustekniker och har tappat bort en stjärna'              if rnd < 87
    return 'har blivit spådd att mörda påven'                                 if rnd < 93
    return "är utsänd av en gud (#{self.livsaskadning})"
  end
  
  # Tabell 10.4.1 - Inblandning. Returnerar nil om ingen är inblandad
  def inblandning
    rnd = rand(100)
    return nil                                                  if rnd < 50
    return "skurken #{self.ny_skurk.name} från nutiden"         if rnd < 75
    return "rymdskurken #{self.ny_rymdskurk.name} från nutiden" if rnd < 90
    return "en #{self.random_ras(nil, false).name}"             if rnd < 97
    return "en tidsfarare från #{self.historie_niva}-nivå"
  end
  
end
