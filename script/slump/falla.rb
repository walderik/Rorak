# Tabell 7 - Fälla
class Falla < Berattelse
  # Det som lockar dit gruppen
  LOCKBETEN = ['Gruppen får en inbjudan med guldkant till en fest med %{musik}. Ingen känner igen avsändaren','Ett brev meddelar att gruppen har ärvt %{sak} av en släkting som ingen har hört talas om','Ett nödrop hörs på radion: "Hjälp, vi är omringade av %{flera_djur}!" Sedan blir det tyst',
               'En skattkarta flyter i land i en flaska. Den är misstänkt välritad','%{Personen} ber gruppen om hjälp med att leta efter %{djur} som har rymt','Gruppen har vunnit första pris i en tävling i %{idrott} som de aldrig har ställt upp i','Gruppen får ett telegram från sig själva: "Kom genast. Ta med %{sak}"',
               'På anslagstavlan sitter en lapp: "Hjältar sökes. Bra lön. Ingen fara alls"']
  
  VARNINGAR = ['Den som är uppmärksam ser att dammet på golvet är utlagt med linjal','Den som lyssnar noga hör någon fnissa','På väggen har någon ristat "gå inte längre", men färgen har flagnat','Det luktar nymålat och %{vatska}','%{Djur} sitter vid ingången och skakar på huvudet',
               'Allting är lite för enkelt','Precis innanför dörren ligger hatten efter den förra hjälten']
  
  # Vad som händer när fällan slår igen
  SLAR_IGEN = ['När fällan slår igen spelas %{musik} ur dolda högtalare','När fällan slår igen låses alla dörrar, och nyckeln ligger i magen på %{djur}','När fällan slår igen börjar skurken ett tal som tar en timme, och det är inspelat','När fällan slår igen släcks allt ljus, och något börjar röra sig',
               'När fällan slår igen delas golvet i två delar, så att gruppen skiljs åt','När fällan slår igen börjar %{vatska} rinna in genom väggarna','När fällan slår igen händer först ingenting alls. Det är det värsta']
  
  # Varför skurken vill åt dem. Texten 'Hon ...'
  MOTIV = ['vill hämnas på gruppen för en gammal oförrätt','behöver gruppens rymdraket','samlar på hjältar och har plats för några till','vill ha publik när %{skurkhon} framför %{musik}','vill testa fällan innan den säljs till högstbjudande','har blandat ihop gruppen med några andra',
           'vill hålla gruppen sysselsatt medan något mycket värre händer i %{land}','har fått betalt av %{nagon}, som vill ha gruppen ur vägen']
  
  UTVAGAR = ['En ventilationstrumma leder ut, men där bor %{flera_djur}','Fällan har en avstängningsknapp, men den sitter bakom %{mobel} i nästa rum','%{Personen} har suttit fast där i %{antal} år och vet vägen ut, men vill inte vara ensam kvar','Den som byggde fällan skruvade fast en skylt med telefonnumret till sin verkstad',
             'Fällan går att lura med %{sak} och lite tålamod','Väggarna är av %{material}, och de löses upp av %{vatska}','Vakten är ensam och kan övertalas med ett parti schack','Det finns en hemlig dörr, och den öppnas om någon spelar %{musik}']
  
  BRATTOM = ['Fällan gör slut på sina fångar %{frist}','%{Frist} kommer skurken för att titta på resultatet','Luften räcker inte längre än så här: den tar slut %{frist}','%{Frist} sprängs alltihop, för skurken lämnar aldrig några spår']
  
  KRANGEL = ['Det finns en fälla till, strax utanför utgången','Fällan är gillrad för några helt andra, och de är på väg','En av dem som sitter fast är egentligen skurken själv, i förklädnad','Det som såg ut som lockbetet är äkta och behöver verkligen hjälp',
             'Skurken har själv fastnat i fällan och vill samarbeta','Fällan är godkänd av myndigheterna, och det är olagligt att förstöra den',
             'Fällan är så gammal att den slår igen i slow motion','Fällan har en egen vilja och har börjat tycka om sina fångar',
             'Det finns en till grupp i fällan, ledd av %{personen}, och de vill äta upp förrådet själva','Alla försök att ta sig ut gör fällan större',
             'Fällan är inomhus i en annan fälla, som är ännu större','Det går att lämna fällan när som helst, men det vet bara den som frågar',
             'Fällan visas direkt i televisionen, och tittarna röstar om vad som skall hända','Den som tar sig ut först måste lämna kvar någon annan',
             'Ritningarna till fällan såldes som pussel, och %{personen} har den sista biten']
  
  # Fällan som huvuduppgift, berättad som en historia
  def berattelse
    self.ny_berattelse(@scenario.skurk.slumpa)
    fallan = "Där väntar fällan: #{self.text}"
    return self.historia([self.stycke([LOCKBETEN.sample, 'Spåret leder till %{plats}', VARNINGAR.sample]), self.stycke([fallan, "Den drabbar #{self.drabbad}", SLAR_IGEN.sample]),
                          self.stycke([self.skurken, '%{Skurkhon} ' + MOTIV.sample] + self.tillhallet), self.stycke([UTVAGAR.sample, BRATTOM.sample]), self.komplikation(KRANGEL)])
  end
  
  # Tabell 7 - Fälla
  def slumpa
    return ["Fällan är #{self.text}", "Den drabbar #{self.drabbad}", "Bakom fällan ligger skurken #{@scenario.skurk.slumpa.name}",
            "Platsen är #{@scenario.plats.slumpa}"].map{|line| self.mening(line)}
  end
  
  # Vem som går i fällan
  def drabbad
    rnd = rand(100)
    return 'rymdhjälten i gruppen med flest Hjältepoäng' if rnd < 70
    return 'någon annan i gruppen'                       if rnd < 90
    return @scenario.roll(@scenario.upptackt.persontyp)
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
