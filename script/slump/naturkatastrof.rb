# Tabell 4 - Naturkatastrof
class Naturkatastrof < Berattelse
  # Tecknen som kom innan katastrofen
  FOREBUD = ['Väderleksrapporten lovade sol','Hela natten flydde %{flera_djur} åt samma håll','Seismografen ritade först ett porträtt av %{nagon} och gick sedan sönder','Väderkvinnan på radion började gråta mitt i sändningen',
             'Det var en ovanligt vacker morgon, och %{nagon} %{syssla}','Alla barometrar pekade på ett streck som inte har funnits där förut','%{Tid_sedan} blev det alldeles tyst, till och med %{insekter} höll andan',
             '%{Personen} varnade för det här i flera år och blev utskrattad varje gång']
  
  FOLJDER = ['I affärerna finns det inte ens %{sak} kvar','Vägarna är fulla av flyktingar med %{flera_djur} på släp','Alla rymdbussar är fullbokade, och biljetterna säljs för %{antal} gånger priset','Regeringen uppmanar alla att bära hatt och hålla sig lugna',
             'Hundratals har tagit skydd i en bunker, där någon envisas med att spela %{musik}','Försäkringsbolagen har stängt och tagit telefonen med sig','Plundrare drar fram genom gatorna, utklädda till %{flera_djur}','Skolorna håller öppet, för läxorna är ju redan utdelade']
  
  ANLEDNINGEN = ['Experterna skyller på %{flera_djur}, men den verkliga anledningen är en annan','Det finns en anledning, men den är hemligstämplad','Bara några få känner till anledningen','Anledningen stod i ett brev som ingen orkade läsa färdigt']
  
  # Experten som vet råd. Texten 'Hon ...'
  EXPERTEN = ['har en plan, men den kräver %{sak} av %{material}','vill skjuta iväg en raket lastad med %{vatska}, men saknar någon som vågar styra den','har räknat ut att det upphör om man spelar %{musik} tillräckligt högt','behöver %{antal} %{flera_djur} och mycket rep',
              'vet vad som måste göras, men har glömt var anteckningarna ligger. Troligen är de kvar %{var}','har byggt en maskin som sänder ut %{stralar}, men den startar bara om %{nagon} drar i spaken','behöver hjälp av %{personen}, och de två har inte talat med varandra på %{antal} år',
              'tror att svaret finns %{i_mytisk_plats}']
  
  FOR_SENT = ['%{Frist} är det för sent','Det når sin kulmen %{frist}','%{Frist} lyfter den sista räddningsraketen, med eller utan gruppen']
  
  KRANGEL = ['Experten har räknat fel, men vågar inte erkänna det','En sekt som dyrkar %{gud} vill att det skall hända','En mycket rik familj har köpt alla platser i räddningsraketen','%{Personen} tjänar pengar på katastrofen och saboterar allt räddningsarbete',
             'Planen räddar alla utom dem som bor %{i_land}','Det går att stoppa, men då händer samma sak %{i_land} i stället','De som skall räddas vägrar att lämna sina %{vaxter}',
             'Ingen tror på katastrofen, trots att den syns genom fönstret','Någon säljer falska skyddsmasker av %{material}',
             'Regeringen har förbjudit ordet "katastrof", och därför går det inte att slå larm','Katastrofen är levande och går att förhandla med',
             '%{Personen} filmar alltihop och vill att det blir ännu värre','Katastrofen lyder ett barn som inte vet om det',
             'Räddningsmanskapet är utklädda skådespelare, och de riktiga sitter inlåsta %{var}',
             'Djuren har redan byggt en räddningsraket och tar bara med sig %{flera_djur}',
             'Det som håller på att förstöras är det enda som hindrar %{monster} från att komma loss']
  
  REGN = ['antimateriameteorer', 'mindre berg', 'meteorer av %{material}', 'pestspridande bakterier', '%{djur}', 'rött slem som fräter','blod',
          'svarta hål', '%{vatska}', 'vatten och så mycket blixtar att vattnet delas upp i syre och väte', 'odöda andar','brinnande meteorer',
          'purpurstenar som orsakar sjukdom']
  
  SJUKDOMAR = ['pest', 'farsot','lungsjuka','böldpest','sjukdom som smittar vilt','blodsjukdom','våldsam klåda']
  
  DOMEDAGSSATT = ['Tiden börjar gå baklänges','Gib Gnab (Big Bang baklänges)','Allt blir damm','Realiteten börjar svikta och allt försvinner','Allt fördubblas gång på gång','Allt exploderar',
                  'Varje planet blir en rymdtidsbubbla i sig','Träd stora som universum börjar växa över allt','Elektromagnetismen försvagas och molekyler löses upp','Värmen försvinner',
                  'Det osannolika blir sannolikt och det sannolika blir osannolikt. Murphys lag kvadreras','Mörkret sprider sig','Ett annat universum kolliderar med vårt',
                  'Tiden tar slut','Universum halveras bit för bit']
  
  FANATIKERTYPER = %w(frihetsälskande stirrande dum extrem känslokall mördande rik fattig galen psykopatisk ologisk skrikande lönnmördande fradgetuggande barnhatande barnälskande viskande)
  
  SPRIDNINGSSATT = ['nästan omärkligt långsamt från ursprungsplatsen','i plötsliga hopp utåt från ursprungsplatsen','snabbt på %{dagar} dagar',
                    'med plötsligt uppdykande här och där', 'med kraftigt accelererande spridning från ursprungsplatsen', 'med %{djur}',
                    'som en modefluga','bakåt genom tiden','med poesi','med %{musik}','med %{musik2} spelad av magiker med %{magi}']
  
  # Tabell 4 - Naturkatastrof
  #  Slå först på [Tab. 4.1] för typ av katastrof (den hänvisar oftast till
  #  en plats också). Sedan skall du slå på [Tab. 4.2] för orsaken till
  #  katastrofen.
  def slumpa
    return [self.mening(self.katastroftyp), self.mening(self.anledningen('Anledningen'))]
  end
  
  # Katastrofen som huvuduppgift, berättad som en historia
  def berattelse
    self.ny_berattelse
    katastrof = self.katastroftyp
    forskare  = self.ny_inblandad('Vet kanske hur katastrofen går att stoppa', :yrke => @scenario.upptackt.vetenskapsman)
    expert    = '%{Personhon} ' + EXPERTEN.sample
    expert    = self.fyll(expert) # Medan personhon fortfarande är experten
    return self.historia([self.stycke([FOREBUD.sample, katastrof]), self.stycke(FOLJDER.sample(2)), self.stycke([self.anledningen(ANLEDNINGEN.sample)]),
                          self.stycke(["Den som kanske kan hjälpa till är #{self.namn_och_yrke(forskare)}", expert, FOR_SENT.sample]), self.komplikation(KRANGEL)])
  end
  
  # Inledningen följd av orsaken, eller bara att ingen vet varför
  def anledningen(inledning)
    orsak = self.elandesanledning
    return orsak == 'ingen vet varför' ? 'Ingen vet varför det händer' : "#{inledning}: #{orsak}"
  end
  
  # Tabell 4.1 - Katastroftyp
  def katastroftyp
# -------    Tabell 27 är @scenario.plats.slumpa
    #  25-27 Universum kolliderar med ett annat universum [Tab. 4.1.1]
    #  58-60 Slå 1D3+1 ggr till på Tabellen, men platsen är densamma
    #  79-81 Regn av purpurstenar som orsakar sjukdom sänds ut av Rymdhärskare (GO?), [Tab. 27] och [Tab. 1.3]
    rnd = rand(39)
    # Ta 3% i varje steg
    return "Harmoniska svängningar i realiteten får universum att börja spricka och gå under. #{self.universums_slut}" if rnd < 3
    if rnd < 7 # Special för om något händer med en planet så vi bara plockar fram en planet i koden.
      rnd = rand(8)
      planet = @scenario.random_planet
      if rnd < 3
        planet2 = @scenario.random_planet(planet.name)
        planet2.attributes << 'Planeten är på väg att kollidera med ' + planet.name
        planet.attributes << 'Planeten är på väg att kollidera med ' + planet2.name
        return planet.name + ' är på väg att kollidera med ' + planet2.name + '.'
      end
      planet.attributes << 'Planeten är på väg att gå under i en katastrof.'
      return "Supernova i närheten av planeten #{planet.name}."                       if rnd < 4
      return "Planeten #{planet.name} börjar explodera."                              if rnd < 5
      return "Atmosfären försvinner från planeten #{planet.name}."                    if rnd < 6
      return "Giftiga utsläpp gör planeten #{planet.name} dödlig."                      if rnd < 7
      return "Kontinentalplattorna löper amok på planeten #{planet.name}."
    end
    return "Befolkningen #{@scenario.plats.i(@scenario.plats.land)} börjar hallucinera." if rnd < 8
    return "Alla #{@scenario.plats.vid} börjar förvandlas till folk från #{@scenario.plats.land}." if rnd < 9
    return "Entropidöden startar #{@scenario.plats.vid}."         if rnd < 10
    return "Storm i rymdtidsväven öppnar hål mellan #{@scenario.plats.slumpa} och #{@scenario.plats.slumpa}." if rnd < 11
    regns = Tabell.fyll(REGN,
            :material => @scenario.rymdraket.material_hard, :djur => @scenario.djur.slumpa(false),
            :vatska => @scenario.rymdraket.material_floating)
    return "Regn av #{regns.sample} drabbar #{@scenario.plats.land_el_planet}."                      if rnd < 14
    return "Verkligheten börjar suddas ut #{@scenario.plats.vid}."                            if rnd < 15
    return "Intelligensen börjar försvinna #{@scenario.plats.vid}."                           if rnd < 16
    return "Kraftiga jordbävningar drabbar #{@scenario.plats.slumpa}."                               if rnd < 17
    return "#{%w(Guld Silver Mat Bränsle Vatten).sample} börjar förvandlas till #{@scenario.rymdraket.material_hard} #{@scenario.plats.vid}." if rnd < 18
    return "Universum halveras, och processen startar #{@scenario.plats.vid}."                    if rnd < 19
    return "Invasion av #{@scenario.djur.slumpa(false)} #{@scenario.plats.vid}."              if rnd < 20
    return "Gravitationen börjar #{%w(öka öka minska fluktera).sample} #{@scenario.plats.vid}." if rnd < 21
    return "Översvämning drabbar #{@scenario.plats.land_el_planet}."                                 if rnd < 22
    if rnd < 23
      pest = SJUKDOMAR.sample
      return pest.capitalize + " bryter ut #{@scenario.plats.vid}."
    end
    return "Det är matbrist #{@scenario.plats.i(@scenario.plats.land_el_planet)}."                     if rnd < 24
    return "#{HimlaKropp.random(@scenario).sub(/\A./){|c| c.upcase}} sliter sig loss ur sin bana och seglar mot #{@scenario.plats.slumpa}." if rnd < 25
    return "Befolkningen #{@scenario.plats.i(@scenario.plats.land_el_planet)} börjar att få PSI-kraften '#{@scenario.psi.slumpa}', som de inte kan kontrollera" if rnd < 26
    return "Många och vilda vulkanutbrott drabbar #{@scenario.plats.land_el_planet}." if rnd < 27
    return "Jordskred och markförskjutningar drabbar #{@scenario.plats.slumpa}."      if rnd < 28
    return "En jätteinsektinvasion drabbar #{@scenario.plats.slumpa} med #{@scenario.djur.insekt(false)}." if rnd < 29
    return "Jättelika #{@scenario.djur.mamalian(false)} anfaller och invaderar #{@scenario.plats.slumpa}." if rnd < 30
    return "Alla #{@scenario.plats.i(@scenario.plats.land)} drabbas av ett gasmoln som gör att de kan #{@scenario.mutation.slumpa}" if rnd < 31
    return "Alla #{@scenario.plats.vid} drabbas av ett regn av #{regns.sample} som gör att de #{@scenario.mutation.mutationsperiod} kan #{@scenario.mutation.slumpa}" if rnd < 32
    return "Reklamen uppfinns #{@scenario.plats.vid} av en falsk företagsledare, som egentligen är skurken #{@scenario.skurk.slumpa.name}." if rnd < 33
    return "Porrtidningen uppfinns av skurken #{@scenario.skurk.slumpa.name} #{@scenario.plats.vid}." if rnd < 34
    return "Vetenskapsmannen #{@scenario.upptackt.ny_vetenskapsman(:is_ond => true, :skp_bonus => 25).name} tröttnar på livet och sabbar allt. #{self.universums_slut}" if rnd < 35
    return "En fruktansvärd farsot drabbar #{self.massoffer}."                        if rnd < 36
    return "Den babyloniska språkförbistringen drabbar #{self.massoffer}."            if rnd < 37
    return "En massiv våg av otur drabbar #{self.massoffer}."                         if rnd < 38
    return "Den onda guden #{@scenario.overnaturligt.gudanamn} vill börja om från begynnelsen. #{self.universums_slut}"
  end
  
  # Tabell 4.1.1 - Universums slut
  #  Slå först på [Tab. 4.1.1.1] för domedagsmetod. Sedan på [Tab.
  #  4.1.1.2], för hur domedagen sprider sig. Sist slår du på [Tab. 27],
  #  för att se var Universums slut börjar visa sig.
  def universums_slut
    return Tabell.stor(self.domedagsmetod) + '. Det sprider sig ' + self.spridning + ', ut från ' + @scenario.plats.slumpa + '.' if rand(100) < 50
    return Tabell.stor(self.domedagsmetod) + '. Det sprider sig ' + self.spridning + ' och startar från ' + @scenario.plats.slumpa + '.'
  end
  
  # Tabell 4.1.1.1 - Domedagssätt
  def domedagsmetod
    rnd = rand(101)
    if rnd < 6
      bem = @scenario.ny_ras(false)
      return "Flerdimensionella #{bem.name} fyller upp allt tomrum"
    end
    return "Allt äts upp av #{@scenario.djur.slumpa(false)} från ett annat universum" if rnd < 10
    return "Flerdimensionella #{@scenario.djur.slumpa(false)} fyller upp allt tomrum" if rnd < 13
    texts = DOMEDAGSSATT
    return texts.sample
  end
  
  # Tabell 4.1.1.2 - Spridning
  # Texten 'Det sprids  ...'
  def spridning
    return "med den ovetande och oskyldiga resenären #{@scenario.upptackt.ny_persontyp(:is_ond => false).name}" if rand(100) < 10
    return "medvetet av den nyfikna forskaren #{@scenario.upptackt.ny_vetenskapsman.name}" if rand(100) < 5
    if rand(100) < 5
      fanatism = FANATIKERTYPER
      fanatiker ||= @scenario.ny_person(:attributes => ["#{fanatism.sample} fanatiker"]) if rand(100) < 60
      fanatiker ||= @scenario.ny_person(:attributes => ["#{fanatism.sample} och #{fanatism.sample} fanatiker"])
      if fanatiker.alignment == 'ond'
        fanatiker.ond_religion = 'Dyrkar fanatiskt ' + @scenario.overnaturligt.ond_gud
        fanatiker.skp += 10
      end
      return 'med den religiösa fanatikern ' + fanatiker.name
    end
    if rand(100) < 5
      hist = @scenario.plats.niva
      traveller = @scenario.ny_person(:attributes => ["Tidsresenär från en tid på #{hist}"])
      return "med tidsresenären #{traveller.name} (från en tid på #{hist})"
    end
    texts = Tabell.fyll(SPRIDNINGSSATT,
            :dagar => (rand(7)+rand(8)+2), :djur => @scenario.djur.slumpa(false), :musik => @scenario.musik.slumpa,
            :musik2 => @scenario.musik.slumpa, :magi => @scenario.magi.slumpa(true))
    return texts.sample
  end
  
  # Tabell 4.1.2 - Massoffer
  def massoffer
    rnd = rand(100)
    return 'människorna'                                                    if rnd < 5
    return 'ekologin'                                                       if rnd < 10
    return @scenario.djur.slumpa(false)                                     if rnd < 15
    return 'maskiner'                                                       if rnd < 20
    return 'rymdraketer'                                                    if rnd < 25
    return "rasen #{@scenario.random_ras(nil, false).name}"                 if rnd < 30
    return "alla #{%w(kvinnor män).sample}"                                 if rnd < 35
    return @scenario.brott.annat_mal                                        if rnd < 42
    return "en civilisation på #{@scenario.plats.niva} på planeten #{@scenario.random_planet.name}"       if rnd < 46
    return "alla #{@scenario.plats.i(@scenario.plats.land)}"                                 if rnd < 51
    return 'alla barn'                                                      if rnd < 55
    return "övernaturliga varelser (#{@scenario.overnaturligt.monstertyp})" if rnd < 60
    return "en hel grupp ur befolkningen (#{@scenario.upptackt.persontyp}) #{@scenario.plats.vid}" if rnd < 65
    return "alla #{@scenario.plats.vid}"
  end
  
  # Tabell 4.2 - Eländesanledning
  # enkel ser till att en kombination av orsaker inte innehåller fler kombinationer
  def elandesanledning(enkel = false)
    rnd = rand(enkel ? 95 : 100)
    return "skurken #{@scenario.skurk.slumpa(:skp_bonus => 5).name} vill hämnas på #{self.massoffer}" if rnd < 4
    return "skurken #{@scenario.skurk.slumpa(:skp_bonus => 5).name} utövar utpressning mot #{@scenario.plats.slumpa}" if rnd < 8
    return "en galen #{@scenario.upptackt.vetenskapsman} experimenterar"                   if rnd < 14
    return "#{Tabell.en(Tabell.med_adjektiv('PSI-kunnig', @scenario.upptackt.persontyp).sub('PSI', 'psi')).sub('psi', 'PSI')} tappar kontrollen över '#{@scenario.psi.slumpa}'" if rnd < 18
    return "det är inledningen på en invasion av #{@scenario.invasion.invasionsstyrka.chomp(',')}" if rnd < 23
    return "det är ett straff från #{@scenario.overnaturligt.gudanamn}"                    if rnd < 27
    return 'ett magnetiskt fel i planetkärnan'                                             if rnd < 30
    return "den onda och maktgalna magikern #{@scenario.ny_person(:is_ond => true, :ar_magiker => true, :onda_egenskaper => rand(2)+1, :skp_bonus => 5, :yrke => 'maktgalen magiker').name} ligger bakom" if rnd < 34
    return 'kosmiska störningar i rymdtidsväven'                                           if rnd < 37
    return "den galna och sjuka ledaren #{@scenario.offer.ny_ledare(:is_ond => true, :onda_egenskaper => rand(3)+1).name} ligger bakom" if rnd < 44
    return "mystiska störningsvibrationer från #{@scenario.plats.mytisk_plats}"            if rnd < 46
    return "den galna och sjuka ledaren #{@scenario.offer.ny_ledare(:is_ond => true, :onda_egenskaper => rand(3)+1).name} förklarar krig" if rnd < 49
    return 'naturen är förgiftad'                                                          if rnd < 52
    return "någon vill dölja ett brott (#{@scenario.brott.text})"                           if rnd < 57
    return "en galen och bitter #{@scenario.upptackt.vetenskapsman} vill hämnas på #{self.massoffer}" if rnd < 61
    return "en upptäckt avslöjades för tidigt (#{@scenario.upptackt.text})"                 if rnd < 65
    return 'det är en kedjereaktion på en annan katastrof'                                 if rnd < 70
    return "en strålsändare skickar ut #{@scenario.stralar.slumpa}"                        if rnd < 73
    return 'ett uppladdat rymdmoln'                                                        if rnd < 75
    return "folket #{@scenario.plats.i(@scenario.plats.mystiskt_land)} känner sig hotade och slår tillbaka" if rnd < 78
    return "störningsvibrationer från ett krig #{@scenario.plats.var_utomhus}"                                            if rnd < 80
    return "#{@scenario.stralar.slumpa} från en supernova nära planeten #{@scenario.random_planet.name}"                                 if rnd < 82
    return "rymdskurken #{@scenario.rymdskurk.slumpa.name} utvidgar sitt territorium"      if rnd < 84
    return "ett arkaiskt katastrofvapen används av misstag av #{Tabell.en(@scenario.upptackt.persontyp)}" if rnd < 86
    return "en genomond mytologisk varelse (#{@scenario.overnaturligt.monstertyp}) vill hämnas på #{self.massoffer}" if rnd < 88
    return "någon vill dölja en kidnappning av #{@scenario.offer.slumpa}"                  if rnd < 90
    return 'ingen vet varför'                                                              if rnd < 95
    # 38-41 1D3+1 orsaker
    orsaker = Array.new(rand(3)+2){ self.elandesanledning(true) }.uniq - ['ingen vet varför']
    return 'ingen vet varför' if orsaker.empty?
    sist = orsaker.pop
    return orsaker.empty? ? sist : orsaker.join(', ') + ' och dessutom ' + sist
  end
end
