# Tabell 27 - Plats, land och tid
class Plats < Tabell
  COUNTRIES       = %w(Mexiko Kanada Irland England Skottland Wales Normandie Frankrike Italien Vatikanstaten Spanien Portugal Tyskland Bayern Schweiz Liechtenstein Ryssland
                       Kina Tibet Turkiet Israel Sahara Arabien Sverige Norge Danmark Island Indien Rajasthan Östereuropa Anderna Amazonas Afrika Centralafrika Antarktis
                       Sibirien Kina Grönland Australien Månen Ukraina Monaco Taklamakanöknen Tonga Japan Ukraina Amasonas)
  
  MYTHIC_COUNTRIES = ['Leng-platån','Shangri-la','Svartalvheim','Nod, landet öster om Eden','Agharta','Atlantis','El Dorado','Mu','Lemuria','Bermudatriangeln','Påskön',
                      'Prästkungen Johannes Rike','Arkadien','Asgård','Jotunheim','Zanzibar','Avalon','Hy-Brazil','Edens trädgård','Hyperborea',
                      'Blåkulla','Andra sidan regnbågen','Helvetet','Månens mörka baksida','Arkadien','Berget Olympus','Jordens insida']
  
  MYTHIC_PLACES = ['Gamla Bagdad','Dis, satans huvudstad','Sodom','Gomorra','Kheopspyramiden','Världens tak','Regnbågens slut','Mitten av nästa vecka',"R’lyeh",'Tartarus',
                   'Vindarnas hem','Öster om månen och väster om solen','Västpolen','Östpolen','Tidens slut','Camelot','Simrishamn','Melniboné','Dantes inferno','Niflheim',
                   'Den gråaste torsdagen i november','Det svarta hålet i Calcutta','Den blinde barberarens klippsalong','Casablanca','Samarkand','Ultima Thule','Valhall',
                   'Illuminatis högkvarter','Hangar 16','Barsoom (Carters Mars)','Stonehenge','Glastonbury','Tenochtitlan','Ixtlan','Nangiala (Lejonhjärtas hem)',
                   'Oz','Platons Staten','Platons Idévärld','Thomas Moores Utopia','Schlaraffenland','Elefanternas kyrkogård','Lilliputtarnas land','Nirvana','Limbo',
                   'Monsterön','Dödskalleön','Moreaus ö','Axis mundi (center av Jorden mellan Himlen och Helvetet)','Elysium','Livets källa','Hel','Iram','Area 51']
  
  KANDA_PLANETER = ['hela Jorden','Mars','Venus','Merkurius','Ceres','Jupiter','Uranus','Neptunus','Pluto','Civilisationens centrum','Vulkan','Planet X']
  
  EN_PREFIX = ['','','','','','','','','','stor ','liten ','gigantisk ','jätteliten ','bortglömd ','hemlig ','förbjuden ','populär ','helig ','enslig ']
  
  ETT_PREFIX = ['','','','','','','','','','stort ','litet ','gigantiskt ','jättelitet ','bortglömt ','hemligt ','förbjudet ','populärt ','heligt ','ensligt ']
  
  # Platser som ingen äger
  PLATSER = ['en %{en}kongress för advokater','en %{en}kongress för clowner',"nyhetsredaktionerna",'en %{en}skönhetstävling',"skolorna","lärarrummen",'en %{en}science fiction-kongress',
             'en %{en}kloak','en %{en}skattgömma för en rymdpirat',"huvudstaden",'en %{en}poesitävling','ett %{ett}universitet','en %{en}kompisklubb','ett %{ett}bröllop',
             'en %{en}begravning','ett %{ett}barnhem','en %{en}plats där androider skapas','ett %{ett}kemilabb','en %{en}rymdkadettskola','en %{en}tunnelbana','en %{en}övergiven väg',
             'en %{en}kocktävling','en %{en}spioncentral','en %{en}urskog','en %{en}jättehemlig anläggning för atombombsprov','en %{en}bergstopp',
             'en %{en}hemlig militär forskningsanläggning','en %{en}filminspelning','en %{en}fabrik','en %{en}glaciär','en %{en}krater','ett %{ett}slagfält','en %{en}kyrkogård',
             'en %{en}kyrkogård för robotar','en %{en}stenring','en %{en}vulkan','ett %{ett}träsk fullt av %{flera_djur}','en %{en}oas','ett %{ett}vrak efter en rymdraket',
             'en %{en}järnvägsstation','en %{en}polisstation','ett %{ett}bibliotek','ett %{ett}fängelse','en %{en}domstol','en %{en}ambassad','en %{en}underjordisk stad',
             'en %{en}demonstration mot robotar','en %{en}världsutställning','en %{en}landningsplats för flygande tefat','ett %{ett}tempel åt %{gud}','ett %{ett}fort',
             'en %{en}robotmarknad','en %{en}forskningsstation','en %{en}fyndplats för %{urtidsdjur}','en %{en}gränsstation mellan två dimensioner','en %{en}väntsal',
             'en %{en}korsväg där det spökar','en %{en}krigskyrkogård','en %{en}flyktingförläggning','en %{en}tullstation','en %{en}bunker','en %{en}plats där tiden står stilla',
             'en %{en}ruinstad','en %{en}militärbas för %{soldater}','en %{en}lägereld','en %{en}djup brunn','en %{en}skog av %{vaxter}','en %{en}grotta full av %{flera_djur}',
             'en %{en}mästerskapstävling i %{idrott}','en %{en}konsert med %{musik}','ett %{ett}hemligt möte för %{soldater}','en %{en}karneval','en %{en}prisutdelning för uppfinnare',
             'ett %{ett}översvämmat laboratorium','en %{en}uppskjutningsramp','en %{en}raketstation','en %{en}mörk gränd','en %{en}labyrint','ett %{ett}bergspass',
             'en %{en}öken av %{material}','en %{en}sjö av %{vatska}','ett %{ett}fotavtryck efter något mycket stort']
  
  # Platser som någon kan tänkas äga. Det är bara de här som kan få 'som ägs av' efter sig
  AGDA_PLATSER = ['ett %{ett}multistellärt bolag',"urangruvor",'en %{en}bank','en %{en}ensligt belägen farm','en %{en}enslig mörk skog','en %{en}restaurang','en %{en}spökstad',
                  'en %{en}kanal','en %{en}rymdkryssare','ett %{ett}köpcentrum','en %{en}tandläkarmotagning','en %{en}pantbank','en %{en}nöjespark','ett %{ett}mentalsjukhus',
                  'en %{en}biograf','en %{en}rymdhamn','en %{en}park','ett %{ett}plutoniumlager','ett %{ett}vapenlager','en %{en}herrklubb','ett %{ett}palats','ett %{ett}städföretag',
                  'ett %{ett}pensionärshem','en %{en}simhall','en %{en}övergiven bondgård','ett %{ett}vadslagningskontor','en %{en}fiskebåt','en %{en}outhyrd semesterstuga',
                  'ett %{ett}hem','en %{en}radiostation','en %{en}snabbmatsrestaurang','ett %{ett}sjukhus','ett %{ett}kärnkraftsverk','en %{en}rymdakademi','ett %{ett}slott',
                  'botten av en %{en}sjö','en %{en}cirkus','en %{en}racingbana','en %{en}flygplats','ett %{ett}hotell','ett %{ett}pensionat','en %{en}skofabrik',
                  'en %{en}robotfabrik (%{robot}robotar)','en %{en}gigantisk fabrik','en %{en}rymdraketfabrik','en %{en}vapenfabrik','ett %{ett}stålverk','ett %{ett}storjordbruk',
                  'ett %{ett}grottsystem','en %{en}teater','en %{en}bridgeklubb','en %{en}rymdbar','en %{en}drive-in-biograf','ett %{ett}observatorium',
                  'en %{en}verkstad för rymdraketer','en %{en}skrotgård för rymdraketer','en %{en}bensinmack för rymdraketer','en %{en}djurpark med %{flera_djur}',
                  'en %{en}odling av %{vaxter}','en %{en}restaurang som serverar %{flera_djur}','en %{en}nattklubb med %{musik}','ett %{ett}kasino','ett %{ett}vaxkabinett',
                  'en %{en}antikvitetsaffär','en %{en}bokhandel för förbjudna böcker','en %{en}leksaksaffär','ett %{ett}tivoli','en %{en}fyr','ett %{ett}bryggeri','en %{en}vingård',
                  'en %{en}undervattensbas','en %{en}lyxkryssare','en %{en}fabrik för elektronhjärnor','ett %{ett}museum för %{urtidsdjur}','en %{en}gruva för %{material}',
                  'en %{en}auktionsfirma','en %{en}begravningsbyrå','en %{en}frisersalong','en %{en}zeppelinare','en %{en}luftskeppshangar','ett %{ett}serietidningsförlag',
                  'en %{en}korvkiosk','ett %{ett}tvätteri','en %{en}klockaffär','en %{en}uppfinnarverkstad','en %{en}fabrik för %{robot}robotar','en %{en}rymdstation',
                  'ett %{ett}spökhus','en %{en}mack för flygande bilar','en %{en}skola för hypnotisörer','ett %{ett}växthus med %{vaxter}','en %{en}plantskola för %{vaxter}',
                  'en %{en}tidningsredaktion','en %{en}filmstudio för monsterfilmer','en %{en}jaktstuga','ett %{ett}laboratorium i ett torn','en %{en}ranch för %{flera_djur}',
                  'en %{en}privat ö','en %{en}fabrik för räknestickor','en %{en}oljerigg','en %{en}skivbutik med %{musik}']

  # Platser som man är på och inte i
  PA_PLATSER = /(Island|Grönland|Hawaii|Månen|Tonga|Zanzibar|ön|platån|Olympus|baksida|Hy-Brazil| ö|polen|regnbågen)\z/
  
  LANDSPREFIX = %w(Västra Östra Norra Övre Bortre Centrala Inre)
  
  MILITARDIKTATURER = %w(sydamerikansk östeuropeisk sydöstasiatisk antarktisk västindisk mellanamerikansk afrikansk)
  
  HISTORISKA_TIDER = ['jägarstenålder','bronsålder','järnålder','romartid','vikingatid','medeltid','renässans','industrialism (1800-tal)','vildavästerntid',
                      'bondestenålder','långt över Jordens nivå','Jordens nuvarande nivå','tidig kolonialtid','människoapkultur','tidig rymdfarartid','samurajtid',
                      'stäppnomadkultur','herdekultur','tidig stadskultur','myrsamhälle','slavstyre','erövrarkultur','krigarkultur','meditationskultur','upplyst och vis kultur',
                      '20-tal','50-tal','1900-tal','1700-tal']
  
  # De tider som inte blir en nivå genom att bara lägga till 'snivå'
  NIVAER = {'renässans' => 'renässansnivå', 'industrialism (1800-tal)' => 'industrialismens nivå (1800-tal)', 'långt över Jordens nivå' => 'en nivå långt över Jordens',
            'Jordens nuvarande nivå' => 'Jordens nuvarande nivå'}
  
  CIVILISATIONSTYPER = ['ociviliserad civilisation','uråldrig civilisation','äldre och visare civilisation','krigarcivilisation','byråkratcivilisation','teknikhatande civilisation',
                        'anarkoindividualistisk teknocivilisation','kleptokratisk civilisation','bioteknikcivilisation','robotslavcivilisation','fredsälskande civilisation',
                        'tidsfararcivilisation','magiskt styrd civilisation','barbarcivilisation','stjärnomspännande civilisation','tidig rymdfararcivilisation']
  
  ANDRA_CIVILISATIONER = ['telepatiskt kunnig, teknikfientlig civilisation','matfixerad civilisation','gudaliknande civilisation']
  
  # Tabell 27 - Plats
  def slumpa
    #  29-30 En militärmakts högkvarter [Tab. 3.2.1 (befolkning) - 3.2.3] och [Tab. 23]

    #  56-60 Planet med annat civilisationsstadium [Tab. 27.2] plus [Tab. 23.1], [Tab. 23.2]

    return @scenario.brott.annat_mal(true) if rand(100) < 2 # 09-10 Något annat [Tab. 6.1]
    # Rader från tabell 27 som hänvisar till saker, forskare, personer och skurkar, 2% var
    rnd = rand(100)
    return @scenario.rymdraket.slumpa                                                               if rnd < 2
    return "ett förråd med #{@scenario.krig.krigsmateriel} #{self.i(self.land_el_planet)}"                if rnd < 4
    return "ett forskningslabb för en #{@scenario.upptackt.vetenskapsman} #{self.i(self.land_el_planet)}" if rnd < 6
    return "ett gigantiskt forskningscentrum för en #{@scenario.upptackt.vetenskapsman} #{self.i(self.land_el_planet)}" if rnd < 8
    return "en fabrik som tillverkar #{@scenario.sak.slumpa(false)} #{self.i(self.land_el_planet)}"       if rnd < 10
    return "boplatsen för en övernaturlig varelse (#{@scenario.overnaturligt.monstertyp}) #{self.i(self.land_el_planet)}" if rnd < 12
    return "en plats som hemsöks av en övernaturlig varelse (#{@scenario.overnaturligt.monstertyp}): #{self.slumpa}" if rnd < 14
    return "ett palats för en härskare (#{Bem.livsaskadning(@scenario)} #{@scenario.offer.ledare}) #{self.i(self.land_el_planet)}" if rnd < 16
    return "en institution för studier av PSI-egenskapen '#{@scenario.psi.slumpa}' #{self.i(self.land_el_planet)}" if rnd < 18
    if rnd < 20
      skurk = @scenario.skurk.slumpa
      return "skurken #{Tabell.genitiv(skurk.name)} högkvarter (#{skurk.tillhall})"
    end
    return "hemmet för #{Tabell.en(@scenario.upptackt.persontyp)} #{self.i(self.land_el_planet)}" if rnd < 22
    rnd = rand(680)
    if rnd < 160 # Platsen är en planet av något slag
#      rnd2 = rand(100)
      planet = @scenario.random_planet
      if rnd < 20
        planet.attributes << 'Ligger nära vårt solsystem'
        return "planeten #{planet.name} i näheten av vårt solsystem" 
      end
      return "närmaste planeten #{@scenario.random_planet.name}" if rnd < 40
      if rnd < 60
        planet.attributes << 'Dödsplanet'
        return "dödsplaneten #{planet.name}" 
      end
      if rnd < 80
        bem = @scenario.ny_ras(true)
        planet.attributes << 'Hemplaneten åt ' + bem.name
        planet.befolkningar << bem.name if rand(100) < 70
        bem.planet = planet
        return "#{Tabell.genitiv(bem.name)} hemplanet #{planet.name}"
      end
      if rnd < 95
        planet.attributes << 'Urtidsplanet'
        return "urtidsplaneten #{planet.name}"
      end
      if rnd < 100
        planet.attributes << 'Har en bebodd mittenkärna'
        return "mitten av planeten #{planet.name}"
      end
      if rnd < 120
        what = %w{rymdhamn rymdstation}.sample
        planet.attributes << 'Har en viktig ' + what
        return "en #{what} på planeten #{planet.name}"
      end
      return "en satellit runt #{@scenario.random_planet.name}" if rnd < 130
      if rnd < 140
        org = self.land
        kolonityp = Planet::KOLONITYPER.sample
        planet.attributes << "Har #{Tabell.en(kolonityp)} från #{org}"
        return "#{Tabell.en(kolonityp)} från #{org} på planeten #{planet.name}"
      end
      if rnd < 150
        org = self.mystiskt_land
        planet.attributes << "Befolkningen koloniserade ursprungligen #{org}"
        planet.befolkningar << planet.get_befolkning if planet.befolkningar.length < 2
        return "hemmen på planeten #{planet.name} för dem som ursprungligen koloniserade #{org}"
      end
      org = self.mystiskt_land
      kolonityp = Planet::KOLONITYPER.sample
      planet.attributes << "Har #{Tabell.en(Tabell.med_adjektiv('gammal', kolonityp))} från #{org}"
      return "#{Tabell.en(Tabell.med_adjektiv('gammal', kolonityp))} från #{org} på planeten #{planet.name}"
    end
    if rnd < 170
      livsa = Bem.livsaskadning(@scenario)
      return "religiösa helgedomar åt #{@scenario.overnaturligt.gudanamn} #{self.i(self.land_el_planet)}" if livsa.include?('ond')
      return "religiösa helgedomar #{self.i(self.land_el_planet)}"
    end
    return HimlaKropp.random(@scenario)              if rnd < 180
    return self.land                                 if rnd < 190
    return "#{Tabell.genitiv(self.land)} militära ledningscentral"  if rnd < 200
    return KANDA_PLANETER.sample if rnd < 220
    return "en liten stad #{self.i(self.land)}"               if rnd < 230
    return "en stäpp #{self.i(self.land)}"                    if rnd < 240
    return "en liten amerikansk stad #{self.i(self.amerika)}" if rnd < 250
    return "en dold grotta #{self.i(self.amerika)}"        if rnd < 260
    return "huvudstaden #{self.i(self.land)}"              if rnd < 270
    if rnd < 280
      plats = self.land_el_planet
      return "ett djursjukhus för #{@scenario.djur.slumpa(false)} #{self.i(plats)}" if rand(100) < 50
      person = @scenario.random_person(plats)
      return "ett djursjukhus för #{@scenario.djur.slumpa(false)} #{self.i(plats)} som ägs av #{person.name}"
    end
    return "ett slott #{self.i(self.mystiskt_land)}"                                            if rnd < 290
    return "en gruva för kristaller som sänder ut #{@scenario.stralar.slumpa} #{self.i(self.land_el_planet)}" if rnd < 300
    return "huvudstaden #{self.i(self.mystiskt_land)}"                                          if rnd < 310
    return "källan till mystiska #{@scenario.stralar.slumpa} #{self.i(self.land_el_planet)}" if rnd < 320
    return "den mystiska platsen #{self.mytisk_plats}"                                    if rnd < 330
    return self.mytisk_plats                                                              if rnd < 340
    return RandomName.stad                                                                if rnd < 350
    return self.land                                                                      if rnd < 360
    
    somewhere   = self.mytisk_plats                    if rand(100)<2
    somewhere ||= RandomName.stad                      if rand(100)<15
    somewhere ||= self.land_el_planet # Anropa bara den här metoden en gång för den kan skapa en ny planet i ett anrop
    
    xn = EN_PREFIX.sample
    xt = ETT_PREFIX.sample
    
    return "en #{xn}skola för #{@scenario.magi.slumpa(true)} #{self.i(somewhere)}" if rnd < 370
    return "en #{xn}#{%w(arena idrottsarena idrottsplats inomhusarena).sample} för #{@scenario.idrott.slumpa} #{self.i(self.land_el_planet)}" if rnd < 375
    if rnd < 380
      person = @scenario.random_person(somewhere)
      return "en #{xn}#{%w(arena idrottsarena idrottsplats inomhusarena).sample} för #{@scenario.idrott.slumpa} #{self.i(somewhere)} som ägs av #{person.name}"
    end
    
    if rnd < 385
      frans = ["gömstället för en mystisk luffare","ett mörkt hörn på en bar där en man väntar","mottagningen hos en läkare"]
      platser = frans.map{|x| x + " #{self.i(somewhere)}"}
      return platser.sample
    end
    
    agd = rand(100) < 30
    plats = (agd ? AGDA_PLATSER : AGDA_PLATSER + PLATSER).sample
    plats = self.fyll(plats.gsub('%{en}', xn).gsub('%{ett}', xt)) + " #{self.i(somewhere)}"
    return plats unless agd
    person = @scenario.random_person(somewhere)
    person.attributes << "Hittas ofta #{self.i(somewhere)}"
    return plats + " som ägs av #{person.name}"
  end
  
  # Var något ligger. Används när en annan tabell bara säger 'en skog' eller 'ett museum'
  def var
    rnd = rand(100)
    return "i #{RandomName.stad}"      if rnd < 40
    return self.i(self.land)           if rnd < 90
    return self.i(self.land_el_planet)
  end
  
  # Var något utomhus ligger, alltså aldrig i en stad eller tomma rymden
  def var_utomhus
    return self.i(rand(100) < 75 ? self.land : "planeten #{@scenario.random_planet.name}")
  end
  
  # Sätter rätt ord framför en plats: 'i Sverige', 'på Island', 'på planeten Mars', 'vid en röd sol'
  def i(plats)
    # Några mytiska platser låter mer som beskrivningar än som namn
    plats = plats.sub(/\A./){|c| c.downcase} if plats =~ /\A(Mitten av|Andra sidan|Öster om|Den |Världens tak|Livets källa|Vindarnas hem|Tidens slut|Regnbågens slut|Månens mörka)/
    return plats          if plats =~ /\Aöster om/
    return 'vid ' + plats if plats =~ /\A(tidens slut|regnbågens slut|livets källa|Stonehenge|Axis mundi)/
    return 'på ' + plats  if plats =~ /\A(planeten |hela Jorden|världens tak|den gråaste|Barsoom|(Mars|Venus|Merkurius|Ceres|Jupiter|Uranus|Neptunus|Pluto|Vulkan|Planet X)\z)/ || plats =~ PA_PLATSER
    return 'i '  + plats  if plats =~ /\A(en tidsdimension|en \S+ (djungel|militärdiktatur))/
    return 'vid ' + plats if plats =~ /\A(en|ett) /
    return 'i '  + plats
  end
  
  # En hel plats från tabell 27 med rätt ord framför, när något händer 'vid en vulkan' men 'i Sverige'
  def vid(plats = self.slumpa)
    return 'på ' + plats     if plats =~ /\A(\S+planeten |\S+ planeten |en satellit|den mystiska platsen|en (\S+ )?stäpp)/ || plats =~ / hemplanet /
    return 'i ' + plats      if plats =~ /\A(mitten av|en (\S+ )?(amerikansk )?(stad|grotta) |kloakerna|huvudstaden)/
    return 'vid ' + plats    if plats =~ /\A(?!en tidsdimension|planeten|hela Jorden|tomma|öde|asteroidbältet)[[:lower:]]/ || plats =~ / militära /
    return self.i(plats)
  end
  
  # Tabell 27.1 - Land
  def land
    prefix = LANDSPREFIX.sample
    rnd = rand(100)
    return prefix + " #{self.amerika}"                                if rnd < 6
    return self.amerika                                               if rnd < 15
    return "en #{MILITARDIKTATURER.sample} militärdiktatur" if rnd < 17
    return "en #{%w(asiatisk afrikansk mellanamerikansk).sample} djungel" if rnd < 19
    return self.mystiskt_land                                         if rnd < 20
    return prefix + ' ' + COUNTRIES.sample                            if rnd < 30
    return prefix + ' ' + self.mystiskt_land                          if rnd < 31
    return COUNTRIES.sample
  end
  
  # Tabell 27.1.1 - Amerika
  def amerika
    rnd = rand(100)
    return 'New England'     if rnd < 25
    return 'Öststaterna'     if rnd < 35
    return 'Sydstaterna'     if rnd < 50
    return 'Louisiana'       if rnd < 55
    return 'Texas'           if rnd < 64
    return 'Mellanvästern'   if rnd < 77
    return 'Klippiga bergen' if rnd < 87
    return 'Kalifornien'     if rnd < 90
    return 'Hollywood'       if rnd < 93
    return 'Alaska'          if rnd < 97
    return 'Hawaii'
  end
  
  # Tabell 27.2 - Historienivå
  def historie_niva
    val  = HISTORISKA_TIDER + HISTORISKA_TIDER + CIVILISATIONSTYPER + ANDRA_CIVILISATIONER
    val += CIVILISATIONSTYPER.map{|x| 'ond ' + x} + CIVILISATIONSTYPER.map{|x| 'fallande ' + x}
    return val.sample + ' med inslag av ' + val.sample if rand(100) < 10
    return val.sample
  end
  
  # Samma tabell, men som en nivå: 'på vikingatidsnivå'. Skicka med en historienivå för att få just den som nivå
  def niva(tid = nil)
    tid ||= self.historie_niva
    forsta, andra = tid.split(' med inslag av ')
    text = NIVAER[forsta] || forsta + 'snivå'
    return andra ? "#{text} med inslag av #{andra}" : text
  end
  
  # Tabell 27.3 - Mystiskt land
  def mystiskt_land
    return MYTHIC_COUNTRIES.sample
  end
  
  # Tabell 27.3.1 - Mytisk plats
  def mytisk_plats
    return self.mystiskt_land if rand(100) < 16
    return MYTHIC_PLACES.sample
  end
  
  # Tabell 27.4 - Land el planet
  def land_el_planet
    rnd = rand(104)
    return HimlaKropp.random(@scenario)                     if rnd < 15
    return 'tomma rymden'                                   if rnd < 18
    return 'öde rymden'                                     if rnd < 21
    return "planeten #{@scenario.random_planet.name}"        if rnd < 50
    return self.land                                        if rnd < 87
    return "en tidsdimension på #{self.niva}" if rnd < 95
    return 'asteroidbältet'                                 if rnd < 100
    return self.mystiskt_land
  end
end
