# Tabell 5 - Upptäckter, med forskarna och personerna som gör dem
class Upptackt < Berattelse
  # Hur gruppen får höra talas om upptäckten
  NYHETEN = ['Det står på första sidan i alla tidningar: "%{Upptackten}"','Längst ner på sidan %{antal} i kvällstidningen, under annonserna för %{sak}, finns en liten notis: "%{Upptackten}"','Ett telegram kommer till gruppen av misstag: "%{Upptackten}"',
             'Ryktet går i alla hamnkrogar mellan %{land} och %{land}: "%{Upptackten}"','%{Personen} har talat i sömnen, och nu vet hela hotellet: "%{Upptackten}"','Radion avbryter ett program med %{musik} för ett extra meddelande: "%{Upptackten}"']
  
  BETYDELSE = ['Om det är sant måste alla läroböcker skrivas om','Det är värt mer än %{allt_material} i hela universum','Det kan göra slut på alla krig, eller starta %{antal} nya','Det bevisar att %{gud} har ljugit','Ingen förstår vad det betyder, men alla är överens om att det är viktigt',
               'Det kan göra alla %{i_land} arbetslösa','Någon hade redan gjort samma upptäckt för %{antal} år sedan, och den personen försvann']
  
  # Vad skurken vill. Texten 'Hon ...'
  VILL_HA = ['vill ta åt sig äran','vill ha upptäckten för sig själv och bygga ett vapen som skjuter %{stralar}','vill att upptäckten glöms bort, för den avslöjar en gammal hemlighet','tänker sälja upptäckten till högstbjudande %{var}','har redan försökt muta alla inblandade med %{sak}',
             'vill offra upptäckaren till %{gud}','påstår sig ha gjort upptäckten först, och har förfalskade papper på det']
  
  # Vad gruppen skall göra. Texten '... ber gruppen att ...'
  UPPDRAG = ['skydda upptäckaren, som får hotbrev varje morgon','ta reda på om det verkligen är sant','hämta bevisen innan någon annan gör det','se till att ingen någonsin får veta mer','följa med på en expedition till platsen, som vakter och bärare',
             'leverera %{sak} till platsen, utan att någon märker det','hitta anteckningarna, som blåste bort i en storm']
  
  UPPDRAGSGIVARE = ['%{Personen}','Ett hemligt sällskap med löjliga hattar','Ett museum','En akademi som inte vill uppge sitt namn','En orolig släkting till upptäckaren','En %{robot}robot med förseglade order']
  
  BRATTOM = ['%{Frist} skall allt visas upp för pressen','%{Frist} når skurkens hantlangare platsen','Spåren försvinner %{frist}','%{Frist} röstar regeringen om att förbjuda alltihop']
  
  KRANGEL = ['Upptäckaren har inte berättat det viktigaste','Alltihop är en bluff, och upptäckaren är själv lurad','Den som egentligen gjorde upptäckten är %{personen}, och ingen har frågat %{personhenne}','Alla som kommer för nära upptäckten börjar tala om %{flera_djur} i sömnen',
             'Upptäckten har gjorts av misstag, och det var något helt annat som borde ha hittats','Någon som ännu inte är född försöker stoppa det genom att resa bakåt i tiden',
             'Upptäckaren har ångrat sig och försöker bränna alla anteckningar','Upptäckten har redan sålts till %{antal} olika köpare',
             'Två upptäckare påstår sig ha varit först, och den andra är %{personen}','Upptäckten är en fälla som har legat och väntat i tusentals år',
             'Upptäckten har börjat upptäcka oss','Det går bara att se upptäckten om man har druckit %{vatska}',
             'Den som läser hela rapporten somnar och vaknar %{i_mytisk_plats}','Upptäckten tillhör enligt en gammal lag den som först sätter sig på den',
             'Upptäckaren är avbildad på en grottmålning från %{tid}']
  
  # Vanliga yrken som annars bara finns i längre varianter i tabell 5.2, till exempel 'ensam skogshuggare'
  ENKLA_YRKEN = %w(skomakare fiskare kontorist assistent ekonom skogshuggare matros flygvärdinna guvernant försäljare möbelsnickare sångare stråltekniker)
  
  # Tabell 5 - Upptäckter
  def slumpa
    return [self.mening(self.text), self.mening("Platsen är #{@scenario.plats.slumpa}"), self.mening("Omgivningens reaktion är #{self.reaktion}")]
  end
  
  # Upptäckten som huvuduppgift, berättad som en historia
  def berattelse
    self.ny_berattelse(@scenario.skurk.slumpa)
    @ord[:upptackten] = self.text
    return self.historia([self.stycke([NYHETEN.sample, 'Platsen är %{plats}']), self.stycke(["Omgivningens reaktion är #{self.reaktion}", BETYDELSE.sample]),
                          self.stycke([UPPDRAGSGIVARE.sample + ' ber gruppen att ' + UPPDRAG.sample, BRATTOM.sample]),
                          self.stycke(["Den som också är intresserad är skurken #{@skurk.name}#{self.skurkens_yrke}", '%{Skurkhon} ' + VILL_HA.sample] + self.tillhallet), self.komplikation(KRANGEL)])
  end
  
  # Tabell 5 - Upptäckter. Bara själva upptäckten
  def text
    rnd = rand(100)
    return "en glömd civilisation av rasen #{@scenario.random_ras(nil, false).name} på #{@scenario.plats.niva} upptäcks av #{@scenario.roll(self.vetenskapsman)}" if rnd < 2
    return "ett ont rymdmonster av rasen #{@scenario.random_ras(nil, false).name} upptäcks av #{@scenario.roll(self.persontyp)}" if rnd < 4
    return "den okända planeten #{@scenario.random_planet.name} hittas av hobbyforskaren #{@scenario.roll(self.vetenskapsman)}" if rnd < 6
    return "en ny naturlag hittas av #{@scenario.roll(self.vetenskapsman)}"               if rnd < 7
    return "en ny maträtt uppfinns av den tjocka #{@scenario.roll(self.persontyp)}"       if rnd < 8
    return "en komplott mot #{@scenario.offer.offer_tabell} upptäcks av #{@scenario.roll(self.persontyp)}" if rnd < 10
    return "en ny djurart, som liknar #{@scenario.djur.slumpa(false)}, siktas av #{@scenario.roll(self.persontyp)}" if rnd < 12
    return "en otillåten ekonomisk transaktion av #{@scenario.skurk.slumpa.name} upptäcks av #{@scenario.roll(self.persontyp)}" if rnd < 13
    return "rymdskurken #{@scenario.rymdskurk.slumpa.name} hittas av #{@scenario.roll(self.persontyp)}" if rnd < 15
    return "en vidrig hemlighet avslöjas av #{@scenario.roll(self.persontyp)}"            if rnd < 16
    return "spår efter ett brott (#{@scenario.brott.text}) hittas av #{@scenario.roll(self.persontyp)}" if rnd < 18
    return "spår av en tidsvikning till #{@scenario.plats.niva} hittas av #{@scenario.roll(self.vetenskapsman)}" if rnd < 19
    return "den försvunna rymdprinsessan #{@scenario.ny_person(:is_man => false, :is_ond => false, :yrke => 'rymdprinsessa').name} hittas av #{@scenario.roll(self.persontyp)}" if rnd < 21
    return "en släkting till någon i gruppen hittas av #{@scenario.roll(self.persontyp)}" if rnd < 22
    return "en vetenskaplig uppfinning görs av #{@scenario.roll(self.vetenskapsman)}"     if rnd < 24
    return "en #{@scenario.offer.ledare}, som har flytt från sitt folk, hittas av den nyhetsläsande #{@scenario.roll(self.persontyp)}" if rnd < 25
    return "en slavhandlare avslöjas av #{@scenario.roll(self.persontyp)}"                if rnd < 26
    return "en regeringsskandal upptäcks av den radiolyssnande #{@scenario.roll(self.persontyp)}" if rnd < 28
    return "Gnab Gib hittas av #{@scenario.roll(self.vetenskapsman)}"                     if rnd < 29
    return "en stålråtta avslöjas av den observanta #{@scenario.roll(self.persontyp)}"    if rnd < 30
    return "en rymdpunkare siktas av den skrämda #{@scenario.roll(self.persontyp)}"       if rnd < 31
    return "den rymdfarande rasen #{@scenario.random_ras(nil, false).name} upptäcks av #{@scenario.roll(self.persontyp)}" if rnd < 35
    return "en havererad rymdraket (#{@scenario.rymdraket.slumpa}) siktas av #{@scenario.roll(self.persontyp)}" if rnd < 37
    return "skurken #{@scenario.skurk.slumpa.name} avslöjas av #{@scenario.roll(self.persontyp)}" if rnd < 39
    return "#{rand(5)+2} skurkar, ledda av #{@scenario.skurk.slumpa.name}, avslöjas av det modiga vittnet #{@scenario.roll(self.persontyp)}" if rnd < 40
    return "en mystisk kemikalie uppfinns av #{@scenario.roll(self.vetenskapsman)}"       if rnd < 41
    return "en hotande virusinfektion isoleras av #{@scenario.roll(self.vetenskapsman)}"  if rnd < 42
    return "spår av ett gammalt krig hittas av den historiekunniga #{@scenario.roll(self.persontyp)}" if rnd < 43
    return "resterna av en utdöd civilisation på #{@scenario.plats.niva} hittas av #{@scenario.roll(self.persontyp)}" if rnd < 44
    return "en polymorf mask hittas av #{@scenario.roll(self.vetenskapsman)}"             if rnd < 45
    return "en magisk symbol för #{@scenario.magi.slumpa(true)} hittas av #{@scenario.roll(self.persontyp)}" if rnd < 47
    return "en rymdvirvel hittas av #{@scenario.roll(self.vetenskapsman)}"                if rnd < 48
    return "en ny bionisk sak (#{@scenario.bioniskt.slumpa}) uppfinns av #{@scenario.roll(self.persontyp)}" if rnd < 49
    return "en meteor av #{@scenario.rymdraket.material_hard} siktas av #{@scenario.roll(self.persontyp)}" if rnd < 50
    return "universums centrum hittas av #{@scenario.roll(self.vetenskapsman)}"           if rnd < 52
    return "en ny musikstil (#{@scenario.musik.slumpa}) upptäcks av den musikaliska #{@scenario.roll(self.persontyp)}" if rnd < 53
    return "en mutant som kan #{@scenario.mutation.mutera} upptäcks av #{@scenario.roll(self.persontyp)}" if rnd < 55
    return "en ny färg uppfinns av #{@scenario.roll(self.vetenskapsman)}"                 if rnd < 56
    return "frusen tid upptäcks av #{@scenario.roll(self.persontyp)}"                     if rnd < 57
    return "hexaheptaedrar uppfinns av #{@scenario.roll(self.vetenskapsman)}"             if rnd < 58
    return "en revolutionerande ny version av en sak (#{@scenario.sak.slumpa(false)}) uppfinns av #{@scenario.roll(self.persontyp)}" if rnd < 60
    return "en sak som har fått liv (#{@scenario.sak.slumpa(false)}) upptäcks av #{@scenario.roll(self.persontyp)}" if rnd < 62
    return "en gömd vulkan upptäcks av #{@scenario.roll(self.persontyp)}"                 if rnd < 63
    return "ett urtidsdjur (#{@scenario.djur.urtidsdjur(true)}) hittas av den kringresande #{@scenario.roll(self.persontyp)}" if rnd < 65
    return "ett lager med #{@scenario.krig.krigsmateriel}, som skurken #{@scenario.skurk.slumpa.name} har gömt, upptäcks av den modiga #{@scenario.roll(self.persontyp)}" if rnd < 67
    return "ett farligt lager med #{@scenario.krig.krigsmateriel}, som tillhör en #{@scenario.offer.ledare}, upptäcks av den modiga #{@scenario.roll(self.persontyp)}" if rnd < 68
    return "strålning (#{@scenario.stralar.slumpa}) som får folk att #{@scenario.mutation.mutera} upptäcks av #{@scenario.roll(self.vetenskapsman)}" if rnd < 70
    return "robotskrot som vaknar till liv upptäcks av #{@scenario.roll(self.persontyp)}" if rnd < 71
    return "en himlakropp ur bana (#{HimlaKropp.random(@scenario)}) siktas av amatörastronomen #{@scenario.roll(self.persontyp)}" if rnd < 75
    return "livets vatten hittas av #{@scenario.roll(self.vetenskapsman)}"                if rnd < 76
    return "en övernaturlig varelse (#{@scenario.overnaturligt.monstertyp}) siktas av #{@scenario.roll(self.persontyp)}" if rnd < 78
    return "en övernaturlig varelse (#{@scenario.overnaturligt.monstertyp}) skapas av #{@scenario.roll(self.vetenskapsman)}" if rnd < 80
    return "en ond övernaturlig varelse (#{@scenario.overnaturligt.monstertyp}), som utger sig för att vara #{@scenario.roll(self.persontyp)}, avslöjas av #{@scenario.roll(@scenario.offer.ledare)}" if rnd < 81
    return "en övernaturlig händelse avslöjas av den ockult intresserade #{@scenario.roll(self.persontyp)}" if rnd < 85
    return "nyckeln till #{@scenario.plats.mystiskt_land} hittas av #{@scenario.roll(self.persontyp)}" if rnd < 86
    return "en PSI-förstärkare (#{@scenario.psi.slumpa}) hittas av en slump av #{@scenario.roll(self.vetenskapsman)}" if rnd < 87
    return "en brunn vars vatten ger PSI-egenskapen '#{@scenario.psi.slumpa}' hittas av #{@scenario.roll(self.vetenskapsman)}" if rnd < 88
    return "elefanternas kyrkogård hittas av den kringresande #{@scenario.roll(self.vetenskapsman)}" if rnd < 90
    return "ett uråldrigt mystiskt byggnadsverk hittas av den kringresande #{@scenario.roll(self.vetenskapsman)}" if rnd < 92
    return "vindarnas ursprung hittas av den bergsbestigande #{@scenario.roll(self.persontyp)}" if rnd < 93
    return "naturförstöring orsakad av skurken #{@scenario.skurk.slumpa.name} upptäcks av den ekologiskt sinnade #{@scenario.roll(self.persontyp)}" if rnd < 94
    return "domens dag (#{@scenario.naturkatastrof.domedagsmetod.sub(/\A./){|c| c.downcase}}) förutsägs av en #{Bem.livsaskadning(@scenario)} religiös fanatiker" if rnd < 95
    return "domens dag (#{@scenario.naturkatastrof.domedagsmetod.sub(/\A./){|c| c.downcase}}) förutsägs av #{@scenario.roll(self.persontyp)}" if rnd < 96
    return "den mytiska platsen #{@scenario.plats.mytisk_plats} hittas av en ren slump av den fattiga #{@scenario.roll(self.persontyp)}" if rnd < 98
    return "livets mening (#{@scenario.annan_handelse.livets_mening}) hittas av #{@scenario.roll(self.persontyp)}, helt utan ambitioner i den riktningen" if rnd < 99
    return "en möjlighet att spara tid upptäcks av den ekonomiskt intresserade #{@scenario.roll(self.persontyp)}"
  end
  
  # Tabell 5.1 - Vetenskapsman. Bara typen av forskare, använd ny_vetenskapsman för en hel person
  def vetenskapsman
    rnd = rand(100)
    return 'rymdforskare'                                                            if rnd < 2
    return 'astrovetenskapsman'                                                      if rnd < 3
    return 'vapenuppfinnare'                                                         if rnd < 5
    return 'upptäckare'                                                              if rnd < 7
    return 'kartograf'                                                               if rnd < 8
    return 'geolog'                                                                  if rnd < 10
    return 'kemist'                                                                  if rnd < 12
    return "strålningsvetenskapsman (expert på #{@scenario.stralar.slumpa})"         if rnd < 14
    return 'biolog'                                                                  if rnd < 16
    return "djurforskare (expert på #{@scenario.djur.slumpa(false)})"                if rnd < 17
    return 'kvinnoforskare'                                                          if rnd < 18
    return "metavetenskapsman (forskar om hur man blir #{self.vetenskapsman})"       if rnd < 19
    return "utforskare av #{@scenario.plats.land}"                                   if rnd < 20
    return "historiker (expert på #{@scenario.plats.niva})"            if rnd < 22
    return "vapenutvecklare (#{@scenario.krig.krigsmateriel})"                       if rnd < 23
    return 'värmeforskare'                                                           if rnd < 24
    return 'kriminolog'                                                              if rnd < 26
    return "krönikör över rymdskurken #{@scenario.rymdskurk.slumpa.name}"            if rnd < 27
    return 'raketingenjör'                                                           if rnd < 29
    return "materialvetenskapsman (expert på #{@scenario.rymdraket.material_hard})"  if rnd < 30
    return "fluiditetsforskare (expert på #{@scenario.rymdraket.material_floating})" if rnd < 31
    return 'forskare kring åldrandets stora hemlighet'                               if rnd < 32
    return 'doktor i invasionsteori'                                                 if rnd < 33
    return "magiforskare (#{@scenario.magi.slumpa(true)})"                           if rnd < 35
    return 'seriös ockultist'                                                        if rnd < 37
    return 'bioniker'                                                                if rnd < 38
    return "artförädlare (#{@scenario.djur.slumpa(false)})"                          if rnd < 40
    return "prylförädlare (förädlar #{@scenario.sak.slumpa(false)})"                 if rnd < 42
    return 'verktygsingenjör'                                                        if rnd < 43
    return "kompositionsingenjör (#{@scenario.musik.slumpa})"                        if rnd < 44
    return "musikvetenskapsman (expert på #{@scenario.musik.slumpa})"                if rnd < 46
    return 'krigsforskare'                                                           if rnd < 47
    return 'doktor i strategi'                                                       if rnd < 49
    return "professor (#{self.vetenskapsman})"                                       if rnd < 52
    return "BeM-forskare (expert på #{@scenario.random_ras(nil, false).name})"       if rnd < 54
    return 'humanist'                                                                if rnd < 56
    return 'mutationsingenjör'                                                       if rnd < 57
    return "planetutforskare (utforskar #{@scenario.random_planet.name})"            if rnd < 59
    return "himlakroppsvetenskapsman (studerar #{HimlaKropp.random(@scenario)})"     if rnd < 61
    return "idrottsvetenskapsman (expert på #{@scenario.idrott.slumpa})"             if rnd < 62
    return 'astronom'                                                                if rnd < 64
    return 'fysiker'                                                                 if rnd < 66
    return 'beteendevetare'                                                          if rnd < 68
    return 'atomforskare'                                                            if rnd < 70
    return 'matematiker'                                                             if rnd < 72
    return 'hypnotisör'                                                              if rnd < 73
    return "PSI-vetenskapsman (kan själv '#{@scenario.psi.slumpa}')"                 if rnd < 74
    return 'drömforskare'                                                            if rnd < 75
    return "robotuppfinnare (#{Person::ROBOTAR.sample}robotar)"                      if rnd < 77
    return 'dimensionsutforskare'                                                    if rnd < 78
    return 'antropolog'                                                              if rnd < 80
    return 'arkeolog'                                                                if rnd < 82
    return 'tortyringenjör'                                                          if rnd < 83
    return 'utforskare av övernaturliga varelser'                                    if rnd < 84
    return 'teolog'                                                                  if rnd < 86
    return "konsthistoriker (expert på #{@scenario.plats.niva})"       if rnd < 88
    return "sökare efter #{@scenario.plats.mystiskt_land}"                           if rnd < 90
    return "PSI-utforskare (undersöker '#{@scenario.psi.slumpa}')"                   if rnd < 92
    return 'medicinare'                                                              if rnd < 94
    return "utforskare av #{@scenario.plats.mytisk_plats}"                           if rnd < 96
    return 'undervattensingenjör'                                                    if rnd < 98
    return 'filosof'
  end
  
  # Skapar en person som är vetenskapsman
  def ny_vetenskapsman(options=Hash.new)
    return @scenario.ny_person((options || Hash.new).merge({:yrke => self.vetenskapsman}))
  end
  
  # Tabell 5.2 - Person. Bara typen av person, använd ny_persontyp för en hel person
  def persontyp
    rnd = rand(112) # Boken har 100 rader, resten är nya
    return 'litet barn'                                                                   if rnd < 3
    return "djur (#{@scenario.djur.slumpa(true)})"                                        if rnd < 4
    return 'hemmafru'                                                                     if rnd < 7
    return 'kontorist som aldrig blir trodd'                                                  if rnd < 8
    return "assistent till en #{self.vetenskapsman}"                                      if rnd < 10
    return 'fiskargubbe'                                                                  if rnd < 11
    return 'lantbrukare'                                                                  if rnd < 12
    return Person::BROTTSLINGSTYPER.sample                                                if rnd < 14
    return 'luffare'                                                                      if rnd < 16
    return 'släkting till någon i gruppen'                                                if rnd < 18
    return "närsynt #{@scenario.offer.ledare}"                                            if rnd < 19
    return 'utpressare'                                                                   if rnd < 20
    return "ond #{self.vetenskapsman}"                                                    if rnd < 22
    return "religiös forskare (#{self.vetenskapsman})"                                    if rnd < 23
    return "besökare av rasen #{@scenario.random_ras(nil, false).name} som aldrig blir trodd" if rnd < 26
    return "berömd #{self.vetenskapsman}"                                                 if rnd < 28
    return 'person som lider'                                                             if rnd < 31
    return 'kapten på en passagerarrymdraket'                                             if rnd < 32
    return "utstött magiker (#{@scenario.magi.slumpa(true)})"                             if rnd < 33
    return "hämndlysten #{self.vetenskapsman}"                                            if rnd < 34
    return 'karavanledare'                                                                if rnd < 35
    return 'ekonom som försöker göra vinst på det hela'                                   if rnd < 37
    return "egotrippad musiker (#{@scenario.musik.slumpa})"                               if rnd < 38
    return 'soldat på övning'                                                             if rnd < 39
    return "mutant som vill ha upprättelse (kan #{@scenario.mutation.mutera})"            if rnd < 40
    return "släkting till en #{@scenario.offer.ledare}"                                   if rnd < 41
    return "idrottare (#{@scenario.idrott.slumpa})"                                       if rnd < 42
    return "besökare från #{@scenario.plats.land}"                                        if rnd < 43
    return 'cirkusdirektör'                                                               if rnd < 44
    return 'gammal vän till någon i gruppen'                                              if rnd < 45
    return 'duktig pojke'                                                                 if rnd < 46
    return 'före detta rymdhjälte'                                                        if rnd < 47
    return 'medlem av Interplanetariska polisen'                                          if rnd < 48
    return 'framtidsvarelse'                                                              if rnd < 49
    return 'medium'                                                                       if rnd < 50
    return Tabell.med_adjektiv('stum', self.persontyp)                                                       if rnd < 51
    return 'skolelev'                                                                     if rnd < 52
    return 'ensam skogshuggare'                                                           if rnd < 53
    return 'psykolog'                                                                     if rnd < 54
    return 'känd storlögnare'                                                             if rnd < 55
    return "general över #{@scenario.soldater.slumpa}"                                    if rnd < 56
    return 'privatdetektiv'                                                               if rnd < 57
    return 'journalist'                                                                   if rnd < 58
    return 'barnvakt'                                                                     if rnd < 59
    return "maktgalen magiker (#{@scenario.magi.slumpa(true)})"                           if rnd < 60
    return "översteprästinna för #{@scenario.overnaturligt.gudanamn}"                     if rnd < 61
    return "möbelsnickare (har just gjort #{@scenario.sak.mobel(false)})"                 if rnd < 62
    return "dotter till en berömd #{self.vetenskapsman}"                                  if rnd < 63
    return 'rymdraketspilot'                                                              if rnd < 64
    return "övernaturlig varelse (#{@scenario.overnaturligt.monstertyp})"                 if rnd < 65
    return "avkomma till ett monster (#{@scenario.overnaturligt.monstertyp})"             if rnd < 66
    return 'flygvärdinna på en berömd lyxrymdraket'                                       if rnd < 67
    return 'kändis'                                                                       if rnd < 68
    return 'filmmagnat'                                                                   if rnd < 69
    return 'rymdprinsessa'                                                                if rnd < 70
    return "kapten i #{@scenario.soldater.flotta}"                                        if rnd < 71
    return "glad matros i #{@scenario.soldater.flotta}"                                   if rnd < 72
    return "religiös fanatiker (#{Bem.livsaskadning(@scenario)})"                         if rnd < 74
    return "sångare (#{@scenario.musik.slumpa})"                                          if rnd < 75
    return 'kock'                                                                         if rnd < 76
    return 'scout'                                                                        if rnd < 77
    return 'gruvarbetare'                                                                 if rnd < 78
    return 'jägare'                                                                       if rnd < 79
    return 'kartograf'                                                                    if rnd < 80
    return "PSI-lärling som kan #{@scenario.psi.slumpa}"                                  if rnd < 81
    return "stråltekniker (#{@scenario.stralar.slumpa})"                                  if rnd < 82
    return "försäljare av #{@scenario.sak.slumpa(false)}"                                 if rnd < 83
    return 'läkare'                                                                       if rnd < 84
    return 'begravningsentreprenör'                                                       if rnd < 85
    return 'ambulansförare'                                                               if rnd < 86
    return 'parlamentariker'                                                              if rnd < 87
    return 'ambassadör'                                                                   if rnd < 88
    return 'domedagsprofet'                                                               if rnd < 89
    return 'kvinna som påstår något märkligt'                                             if rnd < 90
    return "person från #{@scenario.plats.mytisk_plats}"                                  if rnd < 91
    return 'bibliotekarie'                                                                if rnd < 92
    return 'före detta skurk'                                                             if rnd < 93
    return 'lärare'                                                                       if rnd < 94
    return "guvernant från #{@scenario.plats.land}"                                       if rnd < 95
    return Person::ROBOTAR.sample + 'robot'                                               if rnd < 97
    return 'förklädd android'                                                             if rnd < 100
    return ENKLA_YRKEN.sample                                                             if rnd < 108
    return self.vetenskapsman
  end
  
  # Skapar en person från tabell 5.2
  def ny_persontyp(options=Hash.new)
    return @scenario.ny_person((options || Hash.new).merge({:yrke => self.persontyp}))
  end
  
  # Tabell 5.3 - Reaktion. Texten 'Reaktionen är ...'
  def reaktion(enkel = false)
    rnd = rand(enkel ? 65 : 100)
    return 'avståndstagande'                                     if rnd < 5
    return "känslomässig (#{@scenario.annan_handelse.kanslor})"  if rnd < 10
    return 'hyllande'                                            if rnd < 15
    return 'skrämd'                                              if rnd < 20
    return 'panikslagen'                                         if rnd < 25
    return 'ekonomiskt ersättande'                               if rnd < 30
    return "musikaliskt hyllande (#{@scenario.musik.slumpa})"    if rnd < 35
    return 'straffande'                                          if rnd < 40
    return "fientlig (någon har #{@scenario.krig.elakhet})"      if rnd < 45
    return "religiöst hänförd (#{Bem.livsaskadning(@scenario)})" if rnd < 50
    return 'berömmande'                                          if rnd < 55
    return 'nedlåtande'                                          if rnd < 60
    return 'misstrogen, och ingen tror på det'                       if rnd < 65
    return "falsk, men verkar vara #{self.reaktion(true)}"       if rnd < 70
    return 'obefintlig, eftersom alltihop är en illusion'        if rnd < 75
    return "lidelsefull (#{@scenario.annan_handelse.kanslor})"   if rnd < 80
    return 'anklagande'                                          if rnd < 85
    return 'en mediasensation som ingen riktigt tror på'         if rnd < 90
    return 'att skriva vetenskapliga avhandlingar'                          if rnd < 95
    return 'blandad: ' + Tabell.lista(Array.new(rand(3)+2){ self.reaktion(true) }.uniq)
  end
end
