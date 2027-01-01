# Tabell 7 - Fälla
class Falla < Tabell
  # Tabell 7 - Fälla
  def slumpa
    rnd = rand(100)
    drabbad   = 'rymdhjälten i gruppen med flest Hjältepoäng' if rnd < 70
    drabbad ||= 'någon annan i gruppen'                       if rnd < 90
    drabbad ||= @scenario.roll(@scenario.upptackt.persontyp)
    return ["Fällan är #{self.text}", "Den drabbar #{drabbad}", "Bakom fällan ligger skurken #{@scenario.skurk.slumpa.name}",
            "Platsen är #{@scenario.plats.slumpa}"].map{|line| self.mening(line)}
  end
  
  # Tabell 7 - Fälla. Bara själva fällan
  def text
    rnd = rand(101)
    return "en hel dödsplanet (#{@scenario.random_planet.name})"                            if rnd < 2
    return 'en fallucka'                                                                    if rnd < 4
    return 'en singularitetsavskärning'                                                     if rnd < 5
    return 'ett svart hål'                                                                  if rnd < 7
    return 'en repsnara'                                                                    if rnd < 8
    return "en klassisk fälla (#{self.klassisk_falla})"                                     if rnd < 18
    return "ett monster av rasen #{@scenario.random_ras(nil, false).name} som lurar gömt"   if rnd < 20
    return 'hackande blad'                                                                  if rnd < 21
    return "ett saboterat verktyg (#{@scenario.sak.verktyg(false)})"                        if rnd < 23
    return "lönnmördaren #{@scenario.skurk.slumpa.name}"                                    if rnd < 25
    return 'en lönnmördande släkting'                                                       if rnd < 26
    return 'en självförstörande rymdraket'                                                  if rnd < 27
    return 'en mina'                                                                        if rnd < 28
    return "en förklädd #{Person::ROBOTAR.sample}robot"                                         if rnd < 29
    return "en förgiftad sak (#{@scenario.sak.slumpa(false)})"                              if rnd < 31
    return "en ovetande beväpnad oskyldig person: #{@scenario.roll(@scenario.upptackt.persontyp)}" if rnd < 32
    return "en ovetande beväpnad skurk: #{@scenario.skurk.slumpa.name}"                     if rnd < 33
    return 'en ovetande beväpnad släkting till någon i gruppen'                             if rnd < 34
    return 'ett virus'                                                                      if rnd < 35
    return "ett till synes vänligt djur (#{@scenario.djur.slumpa(true)})"                   if rnd < 36
    return 'att luften sugs ut'                                                             if rnd < 37
    return 'saboterade vapen'                                                               if rnd < 39
    return "en laserskjutande sak (#{@scenario.sak.slumpa(false)})"                         if rnd < 41
    return "en snurrande sak (#{@scenario.sak.slumpa(false)})"                              if rnd < 42
    return 'ett trasigt trappsteg'                                                          if rnd < 43
    return 'en snubbeltråd'                                                                 if rnd < 45
    return 'ett saboterat fordon'                                                           if rnd < 47
    return "brinnande #{@scenario.rymdraket.material_hard}"                                 if rnd < 48
    return 'en vän som är en klonad mördare'                                                if rnd < 49
    return 'en vän som är smittad med rymdvirus'                                            if rnd < 50
    return 'radioaktivitet'                                                                 if rnd < 51
    return 'farligt värmeisoleringsmaterial'                                                if rnd < 52
    return 'en gömd vulkan'                                                                 if rnd < 54
    return 'en fallande bomb'                                                               if rnd < 55
    return "en elektriskt ledande sak (#{@scenario.sak.slumpa(false)})"                     if rnd < 56
    return 'spjut ur marken'                                                                if rnd < 57
    return 'rakblad i maten'                                                                if rnd < 58
    return 'en saboterad rymddräkt'                                                         if rnd < 59
    return 'en förstörd styranordning'                                                      if rnd < 61
    return "en hallucinogen sak (#{@scenario.sak.slumpa(false)})"                           if rnd < 62
    return "en förklädd varelse av rasen #{@scenario.random_ras(nil, false).name}"                           if rnd < 64
    return "sövande #{@scenario.musik.slumpa}"                                              if rnd < 66
    return "fallande #{@scenario.djur.slumpa(false)}"                                       if rnd < 67
    return Tabell.en(@scenario.vaxt.med_egenskap('giftig'))                               if rnd < 68
    return 'saboterade glasögon'                                                            if rnd < 69
    return 'värme'                                                                          if rnd < 71
    return 'kyla'                                                                           if rnd < 73
    return 'stigande vatten'                                                                if rnd < 75
    return 'kvicksand'                                                                      if rnd < 76
    return "en exploderande himlakropp (#{HimlaKropp.random(@scenario)})"                   if rnd < 77
    return "ett rymdtidshål till #{@scenario.plats.slumpa}"                                 if rnd < 78
    return 'en saboterad tidtabell'                                                         if rnd < 79
    return 'hyperinflation'                                                                 if rnd < 80
    return 'en lurendrejare'                                                                if rnd < 81
    return 'en sol-och-vårare'                                                                if rnd < 82
    return 'exploderande uran'                                                              if rnd < 83
    return 'segt superlim'                                                                  if rnd < 84
    return 'ett impregnerat lakan'                                                          if rnd < 85
    return 'en exploderande cigarr'                                                         if rnd < 86
    return "en radioaktiv himlakropp (#{HimlaKropp.random(@scenario)})"                     if rnd < 87
    return 'väggar som kommer närmare'                                                      if rnd < 88
    return "ett rullande, krossande klot av #{@scenario.rymdraket.material_hard}"           if rnd < 89
    return "förgiftad vätska (#{@scenario.rymdraket.material_floating})"                    if rnd < 90
    return 'en tidsbomb'                                                                    if rnd < 91
    return "en övernaturlig varelse (#{@scenario.overnaturligt.monstertyp}) som lurar gömd" if rnd < 92
    return "en nedkallad ond gud (#{@scenario.overnaturligt.gudanamn})"                     if rnd < 93
    return "en framkallad ond övernaturlig varelse (#{@scenario.overnaturligt.monstertyp})" if rnd < 94
    return "en svällande varelse i ett dryckeskärl (#{@scenario.overnaturligt.monstertyp})" if rnd < 95
    return 'småspik i favoritmaten'                                                         if rnd < 96
    return "skållhet vätska (#{@scenario.rymdraket.material_floating})"                     if rnd < 97
    return 'en mördarmeteor'                                                                if rnd < 98
    return 'hypnotiserande televisionsapparater'                                            if rnd < 99
    return 'en förklädd mördarrobot'                                                        if rnd < 100
    return "livsfarliga dolda strålar (#{@scenario.stralar.slumpa}) från #{@scenario.sak.slumpa(false)}"
  end
  
  # Tabell 7.1 - Klassisk fälla
  def klassisk_falla
    rnd = rand(100)
    return 'en giftpil'                                           if rnd < 7
    return 'giftgas'                                              if rnd < 14
    return 'en rullande sten'                                     if rnd < 21
    return 'ett ras'                                              if rnd < 28
    return "en fallande sak (#{@scenario.sak.slumpa(false)})"     if rnd < 36
    return 'ett fångstnät'                                        if rnd < 43
    return "en hink med #{@scenario.rymdraket.material_floating}" if rnd < 51
    return 'mörker'                                               if rnd < 58
    return 'skrattgas'                                            if rnd < 65
    return 'fladdermöss'                                          if rnd < 72
    return 'en katapult'                                          if rnd < 79
    return 'en bomb'                                              if rnd < 86
    return 'en fallucka'                                          if rnd < 93
    return 'kokande olja'
  end
end
