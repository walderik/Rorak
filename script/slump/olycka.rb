# Tabell 8 - Olycka
class Olycka < Berattelse
  # Hur det börjar. %{olycka} är till exempel 'en stor olycka (hela Paris drabbas)'
  BORJAN = ['Det var en alldeles vanlig dag, och %{nagon} %{syssla}. Då hände det: %{olycka}','Först hördes ett litet klick. Sedan var det tyst i tre sekunder. Det var %{olycka}','Någon sade: "Vad gör den här knappen?" Resultatet blev %{olycka}',
            '%{Tid_sedan} inträffade %{olycka}, och telefonerna har inte slutat ringa sedan dess','I dagboken hos räddningstjänsten står det bara "hoppsan". Det gäller %{olycka}','Alla säkerhetsföreskrifter följdes till punkt och pricka. Ändå blev det %{olycka}']
  
  # Konstigheterna efteråt
  EFTERAT = ['Sedan dess luktar allt i trakten av %{vatska}','Sedan dess går alla klockor åt fel håll','De som var närmast talar numera bara om %{flera_djur}','Det regnar fortfarande små bitar av %{material}','Ett svagt ljud av %{musik} hörs från olycksplatsen, men ingen vet varifrån',
             'Alla som var där har fått oförklarligt bra handstil','%{Flera_djur} samlas på platsen och bara tittar','Räddningstjänsten kom snabbt, men till fel planet']
  
  UTREDNINGEN = ['Enligt den officiella utredningen var det %{flera_djur}. Den verkliga orsaken är %{orsak}','Ingen vill erkänna det, men orsaken är %{orsak}','Alla skyller på varandra. Orsaken är %{orsak}','Utredningen på %{antal} sidor kommer fram till att orsaken är %{orsak}']
  
  # Hur det går att ställa till rätta
  RATTA_TILL = ['Allt går att vrida tillbaka om någon hittar %{sak} som kastades iväg i smällen','%{Personen} vet hur man lagar det, men är rädd för att få skulden','Någon måste gå in i det drabbade området, och där finns %{monster}','Det krävs %{antal} liter %{vatska} på exakt rätt ställe',
                'Det måste göras om, fast baklänges, och alla som var med måste vara med igen','Det finns en handbok, men den är skriven av %{nagon} och ligger inlåst %{var}','En tidsresa på fem minuter skulle räcka, men den enda tidsmaskinen är inställd på %{tid}']
  
  SPRIDER_SIG = ['%{Frist} inträffar samma sak igen, fast tio gånger värre','%{Frist} går det inte längre att ställa till rätta','Det sprider sig, och når %{land} %{frist}','%{Frist} kommer inspektörerna, och då måste allt se ut som vanligt']
  
  KRANGEL = ['Det var ingen olycka','%{Personen} har tagit på sig skulden, men var inte ens där','%{Personen} vet att det var med flit och kräver pengar för att tiga','De drabbade är mycket nöjda och vill inte ha hjälp','Gruppen finns med på ett fotografi från olycksplatsen, fast de aldrig har varit där',
             'Det som gick sönder höll något instängt, och det är fritt nu',
             'Försäkringsbolaget har skickat %{personen}, som måste bevisa att allt är gruppens fel',
             'Olyckan har blivit en turistattraktion, och ingen vill laga något','Det var tänkt som en övning, men ingen talade om det för olyckan',
             'De som utreder olyckan råkar ut för olyckor','Olyckan räddade av misstag universum från något värre',
             'Ett barn har sparat den del som fattas i en burk och vill inte byta bort den',
             'Olyckan hade förutsagts i detalj av %{personen}, som inte blev trodd och nu är mycket stolt',
             'Alla ritningar är på ett språk som förbjöds för %{antal} år sedan']
  
  # Tabell 8 - Olyckor
  def slumpa
    orsak = self.olycksorsak
    return ["En #{self.olycksskala} har inträffat", "Olyckan är #{self.funktionsprincip}", "Det som påverkas är #{self.drabbat_omrade}",
            "Orsaken är #{orsak}", "Den som drabbas är #{self.drabbad}"].map{|line| self.mening(line)}
  end
  
  # Olyckan som huvuduppgift, berättad som en historia
  def berattelse
    self.ny_berattelse
    @ord[:orsak]  = self.olycksorsak
    @ord[:olycka] = "en #{self.olycksskala}"
    foljd = ["Experterna kallar olyckan #{self.funktionsprincip}", "Det som påverkas är #{self.drabbat_omrade}", "Den som drabbas är #{self.drabbad}", EFTERAT.sample]
    return self.historia([self.stycke([BORJAN.sample]), self.stycke(foljd), self.stycke([UTREDNINGEN.sample]), self.stycke([RATTA_TILL.sample, SPRIDER_SIG.sample]), self.komplikation(KRANGEL)])
  end
  
  # Tabell 8.1 - Funktionsprincip. Texten 'Olyckan är ...'
  def funktionsprincip
    rnd = rand(100)
    return 'social'                                               if rnd < 4
    return 'naturlig'                                             if rnd < 8
    return "övernaturlig (#{@scenario.overnaturligt.monstertyp})" if rnd < 12
    return 'ekologisk'                                            if rnd < 16
    return 'ekonomisk'                                            if rnd < 20
    return 'kommunikationsmässig'                                 if rnd < 23
    return 'arkitektonisk'                                        if rnd < 26
    return 'juridisk'                                             if rnd < 29
    return "historisk (#{@scenario.plats.niva})"    if rnd < 33
    return 'teologisk'                                            if rnd < 36
    return 'magnetisk'                                            if rnd < 40
    return 'personlig'                                            if rnd < 44
    return 'riktad mot gruppen'                                   if rnd < 48
    return 'humanistisk'                                          if rnd < 51
    return 'genetisk'                                             if rnd < 54
    return "musikalisk (#{@scenario.musik.slumpa})"               if rnd < 57
    return "magisk (#{@scenario.magi.slumpa(true)})"              if rnd < 60
    return 'dimensionsskiftande'                                  if rnd < 63
    return "idrottslig (#{@scenario.idrott.slumpa})"              if rnd < 66
    return 'sjukdomsartad'                                        if rnd < 70
    return 'moralisk'                                             if rnd < 74
    return 'kulinarisk'                                           if rnd < 77
    return 'kemisk'                                               if rnd < 80
    return 'styrd av naturlagarna'                                if rnd < 84
    return 'fysisk'                                               if rnd < 88
    return 'förruttnande'                                         if rnd < 91
    return 'logisk'                                               if rnd < 95
    return "känslomässig (#{@scenario.annan_handelse.kanslor})"   if rnd < 99
    return 'tidsmässig'
  end
  
  # Tabell 8.2 - Skala på olycka
  def olycksskala
    rnd = rand(100)
    return 'liten olycka (som att sticka sig i fingret)'          if rnd < 14
    return 'mellanstor olycka (en liten grupp människor drabbas)' if rnd < 29
    return "stor olycka (hela #{RandomName.stad} drabbas)"        if rnd < 44
    return "gigantisk olycka (hela befolkningen #{@scenario.plats.i(@scenario.plats.land)} drabbas)" if rnd < 58
    return "planetär olycka (befolkningen på #{Planet.vilken(@scenario, 'Hela befolkningen hotas av en olycka')} hotas)" if rnd < 73
    return "stellär olycka (hela solsystemet kring #{Planet.vilken(@scenario, 'Hela solsystemet hotas av en olycka').sub('hela ', '')} hotas)" if rnd < 87
    return "galaktisk olycka (den börjar vid #{Planet.vilken(@scenario, 'Härifrån sprider sig en olycka i galaxen').sub('hela ', '')} och hotar hela galaxen)"
  end
  
  # Tabell 8.3 - Drabbat område. Texten 'Det som påverkas är ...'
  def drabbat_omrade
    rnd = rand(100)
    return "en princip (#{self.funktionsprincip})"                                         if rnd < 32
    return "#{Tabell.en(@scenario.upptackt.persontyp)}"                                            if rnd < 35
    return 'osteologin'                                                                    if rnd < 36
    return 'fysiken'                                                                       if rnd < 38
    return 'litteraturen'                                                                  if rnd < 40
    return "förmågan att uppskatta en #{@scenario.annan_handelse.situation(true)} situation" if rnd < 42
    return 'förmågan att uppskatta godhet'                                                 if rnd < 43
    return 'förmågan att samarbeta'                                                        if rnd < 45
    return 'förmågan att känna igen saker'                                                 if rnd < 46
    return 'gudsuppfattningen'                                                             if rnd < 47
    return "kroppsdelar (#{@scenario.mutation.kroppsdel})"                                 if rnd < 54
    return 'spegelbilder'                                                                  if rnd < 55
    return 'personer'                                                                      if rnd < 57
    return 'hus'                                                                           if rnd < 59
    return "saker (#{@scenario.sak.slumpa(false)})"                                        if rnd < 61
    return @scenario.djur.slumpa(false)                                                    if rnd < 63
    return @scenario.naturkatastrof.massoffer                                              if rnd < 69
    return 'sinnesorganen'                                                                 if rnd < 71
    return 'växtligheten'                                                                  if rnd < 73
    return 'robotar och androider'                                                         if rnd < 75
    return 'sinnesintrycken'                                                               if rnd < 77
    return "PSI-förmågan '#{@scenario.psi.slumpa}'"                                        if rnd < 79
    return @scenario.stralar.slumpa                                                        if rnd < 80
    return "folks reaktion, som blir #{@scenario.upptackt.reaktion}"                     if rnd < 82
    return 'legender'                                                                      if rnd < 83
    return 'försäkringar'                                                                  if rnd < 84
    return 'brottsligheten'                                                                if rnd < 86
    return 'födan'                                                                         if rnd < 88
    return 'intelligensen'                                                                 if rnd < 90
    return 'uran'                                                                          if rnd < 91
    return "ett ämne (#{@scenario.rymdraket.material_hard})"                               if rnd < 93
    return "en vätska (#{@scenario.rymdraket.material_floating})"                          if rnd < 94
    return 'en släkting till någon i gruppen'                                              if rnd < 96
    return "ledningen (#{@scenario.offer.ledare})"                                         if rnd < 97
    return 'stämningen'                                                                    if rnd < 99
    return "livets mening (#{@scenario.annan_handelse.livets_mening})"
  end
  
  # Tabell 8.4 - Orsak. Texten 'Orsaken är ...'
  def olycksorsak
    rnd = rand(100)
    return "att #{Tabell.en(@scenario.upptackt.persontyp)} snubblade"                                if rnd < 2
    return "ett brott: #{@scenario.brott.text}"                                          if rnd < 5
    return "ett straff för ett brott: #{@scenario.brott.text}"                           if rnd < 8
    return 'ren otur'                                                                    if rnd < 11
    return 'utrotandet av druiderna'                                                     if rnd < 13
    return 'norrskenet'                                                                  if rnd < 15
    return "mattvävare från #{@scenario.plats.land_el_planet}"                           if rnd < 17
    return "#{Tabell.en(@scenario.upptackt.persontyp)}"                                          if rnd < 20
    return 'tusentals felaktiga små metallsprintar'                                      if rnd < 22
    return "en oskyldig demonstrant (#{@scenario.upptackt.persontyp})"                   if rnd < 23
    return "ett elände: #{@scenario.naturkatastrof.elandesanledning}"                                   if rnd < 26
    return "ett experiment som gått fel för en #{@scenario.upptackt.vetenskapsman}"      if rnd < 28
    return "ett förälskat monster (#{@scenario.overnaturligt.monstertyp})"               if rnd < 31
    return "ett plötsligt känsloutbrott (#{@scenario.annan_handelse.kanslor}) av #{Tabell.en(@scenario.upptackt.persontyp)}" if rnd < 32
    return "en invasion av #{@scenario.invasion.invasionsstyrka.chomp(',')}"             if rnd < 34
    return "ett krig #{@scenario.plats.var_utomhus}"                                                                   if rnd < 37
    return "en kedjereaktion på en annan olycka: en #{self.olycksskala}"                                         if rnd < 39
    return "den sadistiska skurken #{@scenario.skurk.slumpa(:skp_bonus => 10).name}"     if rnd < 41
    return "ett läckage av #{@scenario.stralar.slumpa}"                                  if rnd < 43
    return "en kedjereaktion på en katastrof: #{@scenario.naturkatastrof.katastroftyp.chomp('.')}" if rnd < 46
    return 'en svart katt'                                                               if rnd < 47
    return "en stege som skurken #{@scenario.skurk.slumpa.name} ställt ut så att folk går under den" if rnd < 48
    return 'sysslolösa journalister som hittat på alltihop'                              if rnd < 50
    return "den hatiska rymdskurken #{@scenario.rymdskurk.slumpa.name}"                  if rnd < 53
    return "en överreagerande folkmassa (reaktionen var #{@scenario.upptackt.reaktion})" if rnd < 55
    return 'en het debatt'                                                               if rnd < 56
    return "önsketänkande av #{Tabell.en(@scenario.upptackt.persontyp)}"                         if rnd < 58
    return 'grundbulten som har lossnat'                                                 if rnd < 60
    return 'ett konstruktionsfel'                                                        if rnd < 62
    return 'dåligt omdöme'                                                               if rnd < 64
    return 'miljöförstöring'                                                             if rnd < 66
    return "en dåligt planerad diktatur (#{@scenario.offer.ledare})"                     if rnd < 68
    return 'slarv'                                                                       if rnd < 70
    return "en ansvarig person (#{@scenario.upptackt.persontyp}) som somnade"                     if rnd < 72
    return "en varelse av rasen #{@scenario.random_ras(nil, false).name} som inte visste bättre"          if rnd < 74
    return 'en liten bristning i verklighetens väv'                                      if rnd < 76
    return 'felaktigt handhavande av maskiner'                                           if rnd < 78
    return "en överbelastning i en magisk nod (#{@scenario.magi.slumpa(true)})"          if rnd < 80
    return "ett regeringsfel (#{@scenario.offer.ledare})"                                if rnd < 82
    return "en förbannelse av ett monster (#{@scenario.overnaturligt.monstertyp})"       if rnd < 84
    return 'ungdomars omoraliska leverne'                                                if rnd < 86
    return "att #{@scenario.overnaturligt.gudanamn} är orättvis"                         if rnd < 88
    return "sabotage av skurken #{@scenario.skurk.slumpa(:skp_bonus => 10).name}"        if rnd < 90
    return 'en sammansmältning med en alternativ verklighet'                             if rnd < 92
    return 'dåligt dokumenterade interplanetariska säkerhetsföreskrifter'                if rnd < 94
    return "utrotandet av en magisk varelse (#{@scenario.overnaturligt.monstertyp})"     if rnd < 96
    return 'arvssynden'                                                                  if rnd < 98
    return "kosmisk strålning (#{@scenario.stralar.slumpa})"
  end
  
  # Tabell 8.5 - Drabbad. Exakt vem eller vad som drabbas
  def drabbad
    rnd = rand(100)
    return "#{Tabell.en(@scenario.upptackt.persontyp)}"     if rnd < 6
    return @scenario.plats.land_el_planet           if rnd < 12
    return @scenario.plats.slumpa                   if rnd < 18
    return "parterna i ett krig #{@scenario.plats.var_utomhus}"                   if rnd < 21
    return @scenario.rymdraket.slumpa               if rnd < 27
    return @scenario.krig.ras                       if rnd < 34
    return "skurken #{@scenario.skurk.slumpa.name}" if rnd < 39
    return 'någon i gruppen'                        if rnd < 45
    return @scenario.offer.offer_tabell             if rnd < 49
    return @scenario.naturkatastrof.massoffer       if rnd < 95
    return "en liten religiös grupp (#{Bem.livsaskadning(@scenario)}) #{@scenario.plats.var}"
  end
end
