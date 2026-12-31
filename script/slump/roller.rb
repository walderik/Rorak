# Ledare, personer och skurkar
module Roller
  
  # Tabell 1.3 - Ledare. Bara typen av ledare, använd ny_ledare för en hel person
  def ledare
    rnd = rand(100)
    return 'religiös ledare'                                                  if rnd < 3
    return 'demokratisk ledare'                                               if rnd < 6
    return 'karismatisk ledare'                                               if rnd < 8
    return 'diktator'                                                         if rnd < 11
    return 'president'                                                        if rnd < 14
    return 'aristokrat'                                                       if rnd < 16
    return "militär ledare för #{self.soldater}"                              if rnd < 18
    return 'ledare över andra ledare'                                         if rnd < 20
    return 'patriark'                                                         if rnd < 23
    return 'matriarkalisk ledare'                                             if rnd < 25
    return 'hemlig ledare'                                                    if rnd < 28
    return "sektledare för en sekt som dyrkar #{self.gudanamn}"               if rnd < 31
    return 'brottsledare'                                                     if rnd < 34
    return "musikalisk ledare (#{self.musik})"                                if rnd < 36
    return "magikerledare (#{self.magityp(true)})"                            if rnd < 38
    return "utomjordisk ledare för rasen #{self.random_ras(nil, false).name}" if rnd < 41
    return "idrottsledare (#{self.idrott})"                                   if rnd < 43
    return "mutantledare som kan #{self.mutera}"                              if rnd < 46
    return 'ekonomisk ledare'                                                 if rnd < 49
    return 'mediamogul'                                                       if rnd < 52
    return 'monsterledare'                                                    if rnd < 55
    return "PSI-härskare som kan #{self.psi_egenskaper(rand(3)+2)}"           if rnd < 57
    return "maktgalen vetenskapsman som lyckats komma till makten (#{self.vetenskapsman})" if rnd < 59
    return "mystisk ledare från #{self.mystiskt_land}"                        if rnd < 62
    return "vetenskaplig ledare (#{self.vetenskapsman})"                      if rnd < 64
    return 'rättvis ledare med ett förflutet som rymdhjälte'                  if rnd < 67
    return 'vis gammal ledare'                                                if rnd < 69
    return 'skådespelare som är dum men ypperlig på att tala inför folkmassor' if rnd < 72
    return 'hemlig medlem av Rymdilluminati'                                  if rnd < 75
    return 'försäljartyp som kommit upp sig'                                  if rnd < 78
    return "general över #{self.soldater}"                                    if rnd < 80
    return "amiral i #{self.flotta}"                                          if rnd < 82
    return "stor sportstjärna som charmat massorna (#{self.idrott})"          if rnd < 84
    return 'känd filantrop'                                                   if rnd < 86
    return "stor magiker (#{self.magityp(true)}) i #{%w(det_ondas det_godas).sample.tr('_',' ')} tjänst" if rnd < 88
    return "politiker mutad av skurken #{self.ny_skurk.name}"                 if rnd < 90
    return 'genomhederlig och älskad politiker'                               if rnd < 92
    return "utlänning från #{self.land}"                                      if rnd < 94
    return 'adelsman'                                                         if rnd < 96
    return 'monark med långt vitt skägg'                                      if rnd < 98
    return 'förklädd android'
  end
  
  # Tabell 3.2.2 - Parter, typ. Texten 'De är ...'
  def parttyp
    rnd = rand(100)
    return "yrkessoldater (#{self.soldater})"                   if rnd < 5
    return "religiösa fanatiker (#{self.livsaskadning(false)})" if rnd < 10
    return "mutanter som kan #{self.mutera}"                    if rnd < 12
    return 'rebeller'                                           if rnd < 18
    return "folk från #{self.land}"                             if rnd < 21
    return "brottslingar ledda av #{self.ny_skurk.name}"        if rnd < 25
    return 'hungriga'                                           if rnd < 26
    return 'sinneslösa'                                         if rnd < 27
    return "muterande (kan #{self.mutera})"                     if rnd < 29
    return 'kreativt onda'                                      if rnd < 30
    return 'sadistiska'                                         if rnd < 32
    return 'snälla'                                             if rnd < 38
    return 'pacifistiska'                                       if rnd < 40
    return 'tekniska genier'                                    if rnd < 41
    return 'filosofiska'                                        if rnd < 44
    return 'esteter'                                            if rnd < 45
    return "hjärnstyrda av #{self.ny_skurk.name}"               if rnd < 46
    return 'hjärntvättade'                                      if rnd < 48
    return 'barbarer'                                           if rnd < 50
    return 'förbipasserande'                                    if rnd < 51
    return 'stridslystna'                                       if rnd < 54
    return 'kidnappade'                                         if rnd < 55
    return 'pirater'                                            if rnd < 58
    return 'filantroper'                                        if rnd < 59
    return 'köpmän'                                             if rnd < 62
    return 'försäljare'                                         if rnd < 63
    return "imperiesoldater (#{self.soldater})"                 if rnd < 69
    return 'imperiebyråkrater'                                  if rnd < 70
    return "federationstrupper (#{self.soldater})"              if rnd < 72
    return 'vilsekomna'                                         if rnd < 73
    return 'missförstådda'                                      if rnd < 76
    return 'aktivister'                                         if rnd < 79
    return 'oskyldig civilbefolkning'                           if rnd < 84
    return 'gerillasoldater'                                    if rnd < 89
    return 'sinnessjuka'                                        if rnd < 90
    return 'kannibaler'                                         if rnd < 91
    return 'infödingar'                                         if rnd < 93
    return 'hologram'                                           if rnd < 94
    return self.djur(false)                                     if rnd < 95
    return "PSI-kunniga (#{self.psi_egenskaper(rand(2)+1)})"    if rnd < 96
    return 'drogade'                                            if rnd < 98
    return 'vandrarfolk'
  end
  
  # Tabell 3.3.2 - Några är. Texten 'De är ...'
  def nagra_ar
    rnd = rand(100)
    return 'hungriga'                                                         if rnd < 5
    return 'giriga'                                                           if rnd < 10
    return "skurkar ledda av #{self.ny_skurk.name}"                           if rnd < 15
    return 'avundsjuka'                                                       if rnd < 20
    return "ledda av #{self.ny_ledare(:is_ond => true, :onda_egenskaper => rand(4)+2).name}" if rnd < 25
    return 'galna'                                                            if rnd < 30
    return 'drabbade av masspsykos'                                           if rnd < 35
    return 'hypnotiserade'                                                    if rnd < 40
    return 'onda'                                                             if rnd < 45
    return "överkänslosamma (#{self.kanslor})"                                if rnd < 50
    return "religiösa fanatiker (#{self.livsaskadning(false)})"               if rnd < 55
    return 'ungdomsligister'                                                  if rnd < 60
    return "idrottsfantaster (#{self.idrott})"                                if rnd < 65
    return 'sexuellt perverterade'                                            if rnd < 70
    return "yrkeskrigare (#{self.soldater})"                                  if rnd < 75
    return 'överrustade'                                                      if rnd < 80
    return 'starkare än alla andra'                                           if rnd < 85
    return "gudalika och #{self.livsaskadning(false)}"                        if rnd < 90
    return 'dumma'                                                            if rnd < 95
    return 'pacifister'
  end
  
  # Tabell 5.2 - Person. Bara typen av person, använd ny_persontyp för en hel person
  def persontyp
    rnd = rand(100)
    return 'litet barn'                                                       if rnd < 3
    return "djur (#{self.djur(true)})"                                        if rnd < 4
    return 'hemmafru'                                                         if rnd < 7
    return 'kontorist som ingen tror på'                                      if rnd < 8
    return "assistent till en #{self.vetenskapsman}"                          if rnd < 10
    return 'fiskargubbe'                                                      if rnd < 11
    return 'lantbrukare'                                                      if rnd < 12
    return Person::BROTTSLINGSTYPER.sample                                    if rnd < 14
    return 'luffare'                                                          if rnd < 16
    return 'släkting till någon i gruppen'                                    if rnd < 18
    return "närsynt #{self.ledare}"                                           if rnd < 19
    return 'utpressare'                                                       if rnd < 20
    return "ond #{self.vetenskapsman}"                                        if rnd < 22
    return "religiös forskare (#{self.vetenskapsman})"                        if rnd < 23
    return "besökare av rasen #{self.random_ras(nil, false).name} som ingen tror på" if rnd < 26
    return "berömd #{self.vetenskapsman}"                                     if rnd < 28
    return 'person som lider'                                                 if rnd < 31
    return 'kapten på en passagerarrymdraket'                                 if rnd < 32
    return "utstött magiker (#{self.magityp(true)})"                          if rnd < 33
    return "hämndlysten #{self.vetenskapsman}"                                if rnd < 34
    return 'karavanledare'                                                    if rnd < 35
    return 'ekonom som försöker göra vinst på det hela'                       if rnd < 37
    return "egotrippad musiker (#{self.musik})"                               if rnd < 38
    return 'soldat på övning'                                                 if rnd < 39
    return "mutant som vill ha upprättelse (kan #{self.mutera})"              if rnd < 40
    return "släkting till en #{self.ledare}"                                  if rnd < 41
    return "idrottare (#{self.idrott})"                                       if rnd < 42
    return "besökare från #{self.land}"                                       if rnd < 43
    return 'cirkusdirektör'                                                   if rnd < 44
    return 'gammal vän till någon i gruppen'                                  if rnd < 45
    return 'duktig pojke'                                                     if rnd < 46
    return 'före detta rymdhjälte'                                            if rnd < 47
    return 'medlem av Interplanetariska polisen'                              if rnd < 48
    return 'framtidsvarelse'                                                  if rnd < 49
    return 'medium'                                                           if rnd < 50
    return "stum #{self.persontyp}"                                           if rnd < 51
    return 'skolelev'                                                         if rnd < 52
    return 'ensam skogshuggare'                                               if rnd < 53
    return 'psykolog'                                                         if rnd < 54
    return 'känd storlögnare'                                                 if rnd < 55
    return "general över #{self.soldater}"                                    if rnd < 56
    return 'privatdetektiv'                                                   if rnd < 57
    return 'journalist'                                                       if rnd < 58
    return 'barnvakt'                                                         if rnd < 59
    return "maktgalen magiker (#{self.magityp(true)})"                        if rnd < 60
    return "översteprästinna för #{self.gudanamn}"                            if rnd < 61
    return "möbelsnickare (har just gjort #{self.mobel(false)})"              if rnd < 62
    return "dotter till en berömd #{self.vetenskapsman}"                      if rnd < 63
    return 'rymdraketspilot'                                                  if rnd < 64
    return "övernaturlig varelse (#{self.monstertyp})"                        if rnd < 65
    return "avkomma till ett monster (#{self.monstertyp})"                    if rnd < 66
    return 'flygvärdinna på en berömd lyxrymdraket'                           if rnd < 67
    return 'kändis'                                                           if rnd < 68
    return 'filmmagnat'                                                       if rnd < 69
    return 'rymdprinsessa'                                                    if rnd < 70
    return "kapten i #{self.flotta}"                                          if rnd < 71
    return "glad matros i #{self.flotta}"                                     if rnd < 72
    return "religiös fanatiker (#{self.livsaskadning})"                       if rnd < 74
    return "sångare (#{self.musik})"                                          if rnd < 75
    return 'kock'                                                             if rnd < 76
    return 'scout'                                                            if rnd < 77
    return 'gruvarbetare'                                                     if rnd < 78
    return 'jägare'                                                           if rnd < 79
    return 'kartograf'                                                        if rnd < 80
    return "PSI-lärling som kan #{self.psi_egenskap}"                         if rnd < 81
    return "stråltekniker (#{self.ray})"                                      if rnd < 82
    return "försäljare av #{self.sak(false)}"                                 if rnd < 83
    return 'läkare'                                                           if rnd < 84
    return 'begravningsentreprenör'                                           if rnd < 85
    return 'ambulansförare'                                                   if rnd < 86
    return 'parlamentariker'                                                  if rnd < 87
    return 'ambassadör'                                                       if rnd < 88
    return 'domedagsprofet'                                                   if rnd < 89
    return 'kvinna som påstår något märkligt'                                 if rnd < 90
    return "person från #{self.mytisk_plats}"                                 if rnd < 91
    return 'bibliotekarie'                                                    if rnd < 92
    return 'före detta skurk'                                                 if rnd < 93
    return 'lärare'                                                           if rnd < 94
    return "guvernant från #{self.land}"                                      if rnd < 95
    return Person::ROBOTAR.sample + 'robot'                                   if rnd < 97
    return 'förklädd android'
  end
  
  # Tabell 11.1 - Skurktyp. Returnerar inställningar till ny_person
  def skurktyp
    rnd = rand(100)
    return {:yrke => "varelse av den okända rasen #{self.random_ras(nil, false).name}"} if rnd < 2
    return {:yrke => 'släkting till någon i gruppen', :har_relation => true, :onda_egenskaper => rand(2)+1} if rnd < 4
    return {:yrke => 'ledare för en invasionsflotta'}                         if rnd < 6
    return {:yrke => "ond #{self.vetenskapsman}", :skp_bonus => 10}           if rnd < 8
    return {:yrke => "ond härskare (#{self.ledare}) i #{self.land_el_planet}"} if rnd < 10
    return {:yrke => "mutant som kan #{self.mutation}", :skp_bonus => 6, :onda_egenskaper => rand(2)+2} if rnd < 12
    return {:yrke => "galen #{Person::ROBOTAR.sample}robot", :typ => %w(robot android).sample, :skp_bonus => 6} if rnd < 14
    return {:yrke => "ledare för ungdomsligister som är #{self.nagra_ar}"}    if rnd < 16
    return {:yrke => 'korrumperad byråkrat', :onda_egenskaper => rand(3)+2}   if rnd < 18
    return {:yrke => 'barbar', :onda_egenskaper => rand(3)+2}                 if rnd < 20
    return {:yrke => 'mångdimensionell varelse', :skp_bonus => 20}            if rnd < 22
    return {:yrke => 'gangster', :onda_egenskaper => rand(2)+2}               if rnd < 24
    return {:yrke => 'stålråtta', :skp_bonus => 20}                           if rnd < 26
    return {:yrke => 'ond magiker', :ar_magiker => true, :onda_egenskaper => rand(3)+1} if rnd < 28
    return {:yrke => 'omänniska', :onda_egenskaper => rand(2)+2}              if rnd < 30
    return {:yrke => "ond och intelligent #{self.djur(true)}", :onda_egenskaper => rand(2)+1} if rnd < 32
    return {:yrke => "bortglömd sak som vaknat till liv (#{self.sak(false)})", :onda_egenskaper => rand(2)+1} if rnd < 34
    return {:yrke => "någon som kom genom ett tidshål från #{self.historie_niva}-nivå"} if rnd < 36
    return {:yrke => "övernaturlig varelse (#{self.monstertyp})"}             if rnd < 38
    return {:yrke => 'besatt medlem av gruppen'}                              if rnd < 40
    return {:yrke => 'ond handelsman'}                                        if rnd < 42
    return {:yrke => "befälhavare för #{self.soldater} som är #{self.nagra_ar}"} if rnd < 44
    return {:yrke => 'ond eller existentialistisk filosof', :skp_bonus => 20} if rnd < 46
    return {:yrke => "religiös fanatiker som dyrkar #{self.gudanamn}"}        if rnd < 48
    return {:yrke => "ond musiker (#{self.musik})", :onda_egenskaper => rand(2)+1} if rnd < 50
    return {:yrke => 'psykopatisk mördare', :skp_bonus => 8, :onda_egenskaper => rand(4)+2} if rnd < 52
    return {:yrke => 'kapten på en hämndgirig levande rymdraket'}             if rnd < 54
    return {:yrke => "hyrd mördare åt skurken #{self.ny_skurk.name}"}         if rnd < 56
    return {:yrke => 'någon som vill ge igen'}                                if rnd < 58
    return {:yrke => "ond rådgivare till rymdskurken #{self.ny_rymdskurk.name}", :skp_bonus => 20, :onda_egenskaper => rand(4)+2} if rnd < 60
    return {:yrke => "smugglare av #{self.sak(false)}"}                       if rnd < 62
    return {:yrke => "vapensmugglare (#{self.krigsmateriel})"}                if rnd < 64
    return {:yrke => 'ond ekonom', :onda_egenskaper => rand(4)+2}             if rnd < 66
    return {:yrke => "galen #{self.vetenskapsman}"}                           if rnd < 68
    return {:yrke => "ond andreman till skurken #{self.ny_skurk.name}"}       if rnd < 70
    return {:yrke => 'rövare'}                                                if rnd < 72
    return {:yrke => "nationalistterrorist från #{self.land}"}                if rnd < 74
    return {:yrke => "fanatisk #{self.vetenskapsman}"}                        if rnd < 76
    return {:yrke => "#{self.persontyp}, hypnotiserad av #{self.ny_skurk.name}"} if rnd < 78
    return {:yrke => "sinnesförvirrad #{self.ledare} i #{self.land_el_planet}"} if rnd < 80
    return {:yrke => "besatt #{self.persontyp}"}                              if rnd < 82
    return {:yrke => "#{self.persontyp}, utpressad av #{self.ny_skurk.name}"} if rnd < 84
    return {:yrke => "ond tidsresenär från #{self.historie_niva}-nivå", :onda_egenskaper => rand(2)+2} if rnd < 86
    return {:yrke => "övernaturlig kleptoman (#{self.monstertyp})"}           if rnd < 88
    return {:yrke => "kleptoman (#{self.persontyp})"}                         if rnd < 90
    return {:yrke => "voyeur (#{self.persontyp})"}                            if rnd < 92
    return {:yrke => "maktgalen övernaturlig varelse (#{self.monstertyp})", :skp_bonus => 5} if rnd < 94
    return {:yrke => "maktgalen PSI-mästare som kan #{self.psi_egenskaper(rand(4)+rand(4)+2)}", :skp_bonus => 6} if rnd < 96
    return {:yrke => "#{self.persontyp} som blivit galen av sina PSI-egenskaper (#{self.psi_egenskaper(rand(3)+1)})"} if rnd < 98
    return {:yrke => "revoltör från #{self.land}"}
  end
  
  # Tabell 11.2 - Tillhåll
  def tillhall
    rnd = rand(100)
    return 'en källarhåla'                                                    if rnd < 5
    return "en grotta i ett ensligt bergmassiv i #{self.land}"                if rnd < 10
    return "kloakerna i närheten av #{self.plats}"                            if rnd < 14
    return "ett lyxigt högkvarter: #{self.hogkvarter}"                        if rnd < 17
    return "ett förfallet industrikomplex i #{self.land_el_planet}"           if rnd < 22
    return "en förfallen plats: #{self.plats}"                                if rnd < 27
    return 'ett träskjul i en skog'                                           if rnd < 29
    return "en vanskött villa i ett vanligt bostadsområde i #{self.land}"     if rnd < 34
    return "en rymdhangar i närheten av #{HimlaKropp.random(self)}"           if rnd < 37
    return 'ett pampigt kontorshus som tillhör ett multistellärt handelsbolag' if rnd < 41
    return "en infiltrerad regeringsbyggnad i #{self.land}"                   if rnd < 45
    return 'bakom en portabel dimensionsport'                                 if rnd < 48
    return 'ett kringresande teatersällskap'                                  if rnd < 52
    return 'ett fängelse'                                                     if rnd < 55
    return 'en håla i en skog'                                                if rnd < 59
    return 'en större stads tunnelbana'                                       if rnd < 62
    return 'källaren till ett tempel'                                         if rnd < 66
    return 'ett korrumperat universitet'                                      if rnd < 69
    return 'under en sjö'                                                     if rnd < 73
    return "tillsammans med den ökända rymdskurken #{self.ny_rymdskurk.name}" if rnd < 76
    return 'en lagerlokal'                                                    if rnd < 80
    return 'ett laboratorium'                                                 if rnd < 84
    return "ett förråd med #{self.krigsmateriel}"                             if rnd < 87
    return "en port till #{self.mystiskt_land}"                               if rnd < 89
    return "väl dolt på en mytisk plats (#{self.mytisk_plats})"               if rnd < 91
    return 'under en kyrkogård'                                               if rnd < 93
    return 'ett museum'                                                       if rnd < 95
    return 'tillsammans med en korrumperad regering'                          if rnd < 97
    return 'en flott takvåning med utsikt över en större metropol'
  end
  
  # Tabell 12.1 - Rymdskurksyrke. Returnerar inställningar till ny_person
  def rymdskurktyp
    rnd = rand(100)
    return {:yrke => "ond och galen #{self.vetenskapsman}", :skp_bonus => 20} if rnd < 8
    return {:yrke => "ond och sadistisk härskare (#{self.ledare}) i #{self.land_el_planet}", :skp_bonus => 10} if rnd < 16
    return {:yrke => 'barbar'}                                                if rnd < 22
    return {:yrke => 'gangster'}                                              if rnd < 28
    return {:yrke => 'svart magimästare', :ar_magiker => true, :skp_bonus => 20} if rnd < 36
    return {:yrke => 'ond omänniska'}                                         if rnd < 42
    return {:yrke => 'ond växt'}                                              if rnd < 47
    return {:yrke => "ond insekt (#{self.insekt(true)})"}                     if rnd < 55
    return self.skurktyp.tap{|typ| typ[:yrke] += ' som kommit upp sig'}                                                               if rnd < 63
    return {:yrke => "ond gud (#{self.gudanamn})", :skp_bonus => 40}          if rnd < 71
    return {:yrke => 'Galactic Overlord', :skp_bonus => 200}                  if rnd < 78
    return {:yrke => 'rymdpirat'}                                             if rnd < 84
    return {:yrke => "interplanetarisk maktgalen härskare (#{self.ledare})", :skp_bonus => 30} if rnd < 92
    return {:yrke => "ond och maktgalen PSI-mästare som kan #{self.psi_egenskaper(rand(4)+rand(4)+2)}", :skp_bonus => 20}
  end
  
  # Tabell 12.2 - Högkvarter
  def hogkvarter
    rnd = rand(100)
    return "ett upputsat gammalt tillhåll: #{self.tillhall}"                  if rnd < 4
    return "ett ställe som folk tror att det spökar på: #{self.plats}"        if rnd < 7
    return self.mystiskt_land                                                 if rnd < 13
    return 'ett palats i landet Nod, öster om Eden'                           if rnd < 14
    return "som mäktig härskare i ett magiskt land (#{self.mystiskt_land})"   if rnd < 16
    return "svårtillgängliga bergstrakter i #{self.land_el_planet}"           if rnd < 21
    return "ett flyttbart, halvstabilt levande moln över #{self.land_el_planet}" if rnd < 24
    return "gömt i historien på #{self.historie_niva}-nivå"                   if rnd < 30
    return "en underjordisk bunker i #{self.land_el_planet}"                  if rnd < 38
    return "ett isberg i #{self.land_el_planet} som skyddas av en mäktig armé av #{self.soldater}" if rnd < 41
    return "dolt av PSI-sköldar på en annan plats: #{self.plats}"             if rnd < 49
    return "mitten av en gigantisk elektronhjärna på planeten #{self.random_planet.name}" if rnd < 51
    return 'en rymdraket som flyger på Jordens nattsida'                      if rnd < 57
    return "ett palats på en mytisk plats (#{self.mytisk_plats})"             if rnd < 59
    return 'en svart labyrint i ett svart hål'                                if rnd < 61
    return "en stor filminspelning i #{self.land_el_planet}, förklädd till galen #{self.vetenskapsman}" if rnd < 62
    return "nedborrat i #{HimlaKropp.random(self)}"                           if rnd < 68
    return 'mitten av en stjärna'                                             if rnd < 70
    return "ett svart slott på planeten #{self.random_planet.name}"           if rnd < 77
    return "källaren hos en marionetthärskare på planeten #{self.random_planet.name}" if rnd < 83
    return "under ett hav i #{self.land_el_planet}"                           if rnd < 87
    return "en stor, svartmålad och tungt beväpnad rymdraket vid #{self.land_el_planet}" if rnd < 91
    return "ett flygande palats av #{self.material_hard} ovanför #{self.plats}" if rnd < 96
    return "ett mångkilometerstort slott på den mörka sidan av planeten #{self.random_planet.name}" if rnd < 98
    return "ett ställe med en himla massa lönndörrar: #{self.hogkvarter}"
  end
  
  # Skapar en person som är ledare
  def ny_ledare(options=Hash.new)
    return self.ny_person((options || Hash.new).merge({:yrke => self.ledare}))
  end
  
  # Skapar en person från tabell 5.2
  def ny_persontyp(options=Hash.new)
    return self.ny_person((options || Hash.new).merge({:yrke => self.persontyp}))
  end
  
  # Tabell 11 - Slumpskurk. Styrkan (tabell 11.3) sätts i Person
  def ny_skurk(options=Hash.new)
    skurk = {:is_ond => true, :ar_rymdskurk => false, :tillhall => self.tillhall}.merge(self.skurktyp)
    return self.ny_person(skurk.merge(options || Hash.new))
  end
  
  # Tabell 12 - Rymdskurk. Styrkan (tabell 12.3) sätts i Person
  def ny_rymdskurk(options=Hash.new)
    skurk = {:is_ond => true, :tillhall => self.hogkvarter}.merge(self.rymdskurktyp).merge({:ar_rymdskurk => true})
    return self.ny_person(skurk.merge(options || Hash.new))
  end
  
  # Flera PSI-egenskaper i samma text
  def psi_egenskaper(antal)
    return Array.new(antal){ self.psi_egenskap }.uniq.join(' och ')
  end
  
  # Bara namnet på en ond gud, utan skurkpoäng
  def gudanamn
    return self.ond_gud.sub(/ \(\+\d+ SkP\)/, '')
  end
  
  # Bara typen av övernaturlig varelse
  def monstertyp
    return Monster.overnat_varelse({:scenario => self, :stubb => true}).typ
  end
  
end
