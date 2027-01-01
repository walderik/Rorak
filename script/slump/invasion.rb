# Tabell 2 - Invasion
class Invasion < Berattelse
  # Hur det börjar. %{styrka} är de som invaderar
  ANKOMST = ['Radion avbryter ett program med %{musik} för ett extra meddelande: "%{Styrka} invaderar! Stanna inomhus!"','På radarn såg det ut som %{flera_djur}. Nu vet alla bättre. %{Styrka} invaderar',
             'Först trodde alla att det var reklam för %{sak}. Sedan föll de första bomberna. %{Styrka} invaderar','%{Nagon} såg dem först, men ingen lyssnade. Nu är det för sent. %{Styrka} invaderar',
             'Himlen blev mörk mitt på dagen, och det var inte moln. %{Styrka} invaderar','Det kom ett vykort i förväg: "Vi ses snart". Det var inte undertecknat, men nu står det klart. %{Styrka} invaderar',
             'Kyrkklockorna ringer, fast det inte är söndag. %{Styrka} invaderar']
  
  LAGET = ['Försvaret består av %{nagon} och %{djur}','Halva befolkningen har flytt, och den andra halvan säljer biljetter','Armén har av misstag beställt %{sak} i stället för ammunition','Generalerna har gömt sig i en källare och skyller på varandra',
           'Alla vägskyltar har redan bytts ut mot nya, på ett språk som ingen förstår','På torget spelas %{musik} dygnet runt, och alla måste stå i givakt','Borgmästaren har kapitulerat, bytt sida och kapitulerat igen','Affärerna har bara %{vatska} och %{sak} kvar att sälja',
           'Skolbarnen tycker att det är det bästa som har hänt']
  
  # Varför de invaderar. Texten 'Inkräktarna ...'
  MAL = ['vill komma åt allt %{material}','har läst fel på kartan och tror att de är i %{land}','vill att alla skall lyssna på %{musik} och ingenting annat','behöver betesmark åt sina %{flera_djur}','letar efter %{sak} som en gång tillhörde %{gud}',
         'säger att de var här först, för %{antal} tusen år sedan','tänker bygga en rymdmotorväg rakt igenom alltihop','har fått platsen i julklapp och vill bara flytta in','flyr själva från något som är mycket värre','har slagit vad om att det går att göra på en eftermiddag']
  
  MAL_ENSAM = ['vill bevisa att det går att göra helt ensam','vill komma åt allt %{material}','vill ha ett rike att döpa efter sig själv','letar efter %{sak} som en gång tillhörde %{gud}','behöver betesmark åt sina %{flera_djur}']
  
  KRAV_INVASION = ['Lämna över allt %{material}','Alla skall bära hatt, även %{flera_djur}','Förbjud %{musik} för alltid','Skicka er bästa kämpe till en match i %{idrott}','Ge er, eller se %{land} brinna',
                   'Lämna över %{nagon}, oskadd och nytvättad','Alla skall lära sig spela %{musik}','Lämna över gruppen, bunden och inslagen i presentpapper']
  
  ANNARS_INVASION = ['släpper vi lös %{flera_djur}','använder vi %{krigsmateriel}','badar vi alla i %{vatska}','sänder vi ut %{stralar} tills ni ger er','skickas alla till %{tid}, enkel resa']
  
  # Den svaga punkten. Texten 'Inkräktarna ...' går att använda oavsett om de är många eller ensamma
  SVAGHETER = ['tål inte %{vatska}','sover alltid mellan tre och fyra, hur viktigt det än är','springer sin väg vid ljudet av %{musik}','måste lyda den som bär %{sak}','kan inte se något som är täckt av %{material}','gör vad som helst för %{flera_djur}',
               'tappar all lust om någon bjuder på kaffe','är rädda för %{insekter}','kan inte säga nej till en match i %{idrott}']
  
  MOTSTANDET = ['Motståndsrörelsen gömmer sig %{var} och leds av %{personen}','Den enda som har slagit tillbaka dem förut är %{personen}, och %{personhon} har gått i pension','%{Personen} har smugit sig in bland dem, men har inte hört av sig på tre dagar',
                '%{Personen} har byggt ett hemligt vapen som skjuter %{stralar}, men det är bara provat på %{djur}']
  
  KRANGEL = ['Motståndsrörelsen har en förrädare i ledningen: %{personen}','En del av befolkningen trivs bättre med inkräktarna än med den gamla regeringen','Det är gruppens rymdraket som har visat dem vägen','Det här är bara förtruppen',
             'Inkräktarna är egentligen här för att varna för något ännu värre','En annan armé, %{soldater}, är på väg för att hjälpa till och kommer att göra allting sämre',
             'Inkräktarna har blivit inbjudna, och inbjudan är undertecknad av borgmästaren','Inkräktarna och försvararna har börjat gifta sig med varandra',
             'Inkräktarnas ledare har rymt och ber gruppen om skydd','Inkräktarna talar bara genom %{personen}, som översätter fel med flit',
             'Regeringen tänker spränga alltihop %{frist}, med gruppen och alla andra kvar','Inkräktarna är bättre på att sköta stan än de som bodde där förut',
             'Det finns redan en äldre invasion gömd under marken, och den börjar vakna','Inkräktarna har gått vilse och skäms för mycket för att fråga om vägen',
             'Den hemliga planen för försvaret har tryckts i tidningen']
  
  # Tabell 2 - Invasion
  def slumpa
    lines = ["#{self.invasionsstyrka} invaderar", "Platsen är #{@scenario.plats.slumpa}"]
    lines << "De kommer i #{@scenario.rymdraket.slumpa}" if rand(100) < 50
    return lines.map{|line| self.mening(line)}
  end
  
  # Invasionen som huvuduppgift, berättad som en historia
  def berattelse
    self.ny_berattelse
    styrka = self.invasionsstyrka
    ensam  = styrka =~ /\A(Galactic Overlord|den ensamma skurken)/
    @ord[:styrka] = styrka
    raket = "De kommer i #{@scenario.rymdraket.slumpa}" if rand(100) < 50 && !ensam && styrka !~ /raket|rymdskepp|tefat/
    mal   = ensam ? 'Inkräktaren ' + MAL_ENSAM.sample : 'Inkräktarna ' + MAL.sample
    svaghet = ensam ? 'Inkräktaren ' + SVAGHETER.sample.sub('är rädda', 'är rädd') : 'Inkräktarna ' + SVAGHETER.sample
    return self.historia([self.stycke([ANKOMST.sample, 'Målet är %{plats}', raket]), self.stycke([LAGET.sample, mal]), self.kravet(ANNARS_INVASION, KRAV_INVASION),
                          self.stycke(['Alla har en svag punkt', svaghet, MOTSTANDET.sample, ensam ? '%{Frist} är det för sent' : 'Huvudstyrkan kommer %{frist}']), self.komplikation(KRANGEL)])
  end
  
  # Tabell 2 - Invasion. Bara de som invaderar
  def invasionsstyrka
    rnd = rand(100)
    return 'Galactic Overlord'                                                               if rnd < 2
    return "hyperintelligenta varelser från forntiden av rasen #{@scenario.random_ras(nil, false).name}" if rnd < 4
    return 'flygande tefat'                                                                  if rnd < 6
    return "infiltrerande #{@scenario.random_ras(nil, false).name}, som just har upptäckts," if rnd < 8
    return "en armé av #{@scenario.random_ras(nil, false).name}"                             if rnd < 10
    return "den ensamma skurken #{@scenario.skurk.slumpa.name}"                              if rnd < 12
    return "#{Bem.livsaskadning(@scenario, false)} rymdgräshoppor"                           if rnd < 14
    return 'maskiner i rymdraketer'                                                          if rnd < 16
    return "#{Bem.livsaskadning(@scenario, false)} byråkrater"                               if rnd < 18
    return 'ett multistellärt bolag'                                                         if rnd < 20
    return 'slavhandlare i skabbiga rymdraketer'                                             if rnd < 22
    return "en fientlig nation (#{@scenario.plats.land})"                                    if rnd < 24
    return "turister från planeten #{@scenario.random_planet.name}"                          if rnd < 26
    return "ett fientligt imperium (#{@scenario.plats.land})"                                if rnd < 28
    return "#{Bem.livsaskadning(@scenario, false)} religiösa fanatiker"                      if rnd < 30
    return "den överbefolkade rasen #{@scenario.random_ras(nil, false).name}"                if rnd < 32
    return "hungriga och främmande #{@scenario.djur.slumpa(false)}"                          if rnd < 34
    return "förrymda fångar i stulna rymdraketer, ledda av #{@scenario.skurk.slumpa.name},"  if rnd < 36
    return 'undanträngda urinnevånare'                                                       if rnd < 38
    return "magiker med #{@scenario.magi.slumpa(true)}"                                      if rnd < 40
    return 'växtvarelser som odlar nya människor som pumpor'                                 if rnd < 42
    return "zombier styrda av #{@scenario.skurk.slumpa.name}"                                if rnd < 44
    return "#{Bem.livsaskadning(@scenario, false)} mutanter som kan #{@scenario.mutation.mutera}" if rnd < 46
    return "#{Bem.livsaskadning(@scenario, false)} kvinnor i fantastiska rymdskepp"          if rnd < 48
    return "planeten #{@scenario.random_planet.name}"                                        if rnd < 50
    return "en förtryckt minoritet från planeten #{@scenario.random_planet.name}"            if rnd < 52
    return "idrottsfanatiker (#{@scenario.idrott.slumpa}) i grälla rymdskepp"                if rnd < 54
    return 'bombkastare'                                                                     if rnd < 56
    return "vilseledda #{@scenario.random_ras(nil, false).name}, styrda av rymdskurken #{@scenario.rymdskurk.slumpa.name}," if rnd < 58
    return "drogomtöcknade ekobrottslingar i frätande, dolda raketer, ledda av #{@scenario.skurk.slumpa.name}," if rnd < 60
    return "djurvarelser (#{@scenario.djur.mamalian(false)})"                                if rnd < 62
    return "nationalister från #{@scenario.plats.land} i fina rymdraketer"                   if rnd < 64
    return 'Rymdilluminati'                                                                  if rnd < 66
    return "en #{@scenario.offer.ledare} med sitt personliga livgarde"                       if rnd < 68
    return "skuggor ur det förflutna (#{@scenario.plats.niva})"                if rnd < 70
    return 'onda kopior av gruppen'                                                          if rnd < 72
    return "lönnmördare utsända av den listiga brottslingen #{@scenario.skurk.slumpa.name}"  if rnd < 74
    return "tidsresenärer från en tid på #{@scenario.plats.niva}"                        if rnd < 76
    return 'anarkister i svarta rymdraketer'                                                 if rnd < 78
    return "sinneslösa marknadsförare som säljer #{@scenario.sak.slumpa(false)}"             if rnd < 80
    return "en #{Bem.livsaskadning(@scenario)} korstågsarmé av typen #{@scenario.krig.parttyp}, utrustad med #{@scenario.krig.krigsmateriel}," if rnd < 82
    return "#{rand(10)+2} övernaturliga varelser (#{@scenario.overnaturligt.monstertyp}) i en helt otrolig rymdraket" if rnd < 84
    return "#{rand(6)+2} olika övernaturliga varelser från magidimensionen, bland annat #{@scenario.overnaturligt.monstertyp}," if rnd < 86
    return "#{rand(20)+2} övernaturliga varelser (#{@scenario.overnaturligt.monstertyp}) som kräver sin rätt att existera" if rnd < 88
    return "#{Bem.livsaskadning(@scenario, false)} jätteinsekter (#{@scenario.djur.insekt(false)}) i många exakt lika rymdraketer" if rnd < 90
    return "en PSI-kunnig ras som kan #{@scenario.psi.flera(rand(2)+1)}"                     if rnd < 92
    return "en armé från #{@scenario.plats.mystiskt_land}, utrustad med #{@scenario.krig.krigsmateriel}," if rnd < 94
    return "folk från planeten #{@scenario.random_planet.name}, som behöver göra sig av med sitt sopberg," if rnd < 96
    return "människojägare av rasen #{@scenario.random_ras(nil, false).name}"                if rnd < 98
    return "människor från planeten #{@scenario.random_planet.name}, som har blivit kannibaler,"
  end
end
