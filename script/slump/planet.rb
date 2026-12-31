# Allt som finns att veta om en viss planet
# Tabell 23
#  Slå först på [Tab. 23.1] där planettypen avslöjas. Sedan skall du
#  slå en gång på [Tab. 23.2] för att ge planeten attribut. Efter det
#  på [Tab. 23.3] för att se om den är bebodd och med vad i så fall.
class Planet
  
  KOLONITYPER = ['provins','ny koloni','koloni','koloni','koloni','straffkoloni','straffkoloni','jordbrukskoloni','hemlig koloni','bortglömd kolini','militär utpost',
                 'slavjägarkoloni', 'protektorat','trädgårdskoloni','vetenskapskoloni']
  
  PLANETTYPER = ['utslocknad sol','gasjätte','jätteplanet','vattenplanet','isplanet','ökenplanet','tundraplanet','skogsplanet','djungelplanet','asteroid','planet utan sol',
                 'isjätte','träskplanet']
  ALSKAT_OCH_HATAT = ['potatis','klassisk musik', '%{musik}', '%{djur}','stadsplanering','tvätta sig','utbilda sig','höga ljud','pengar','mat','vadslagning',
                      'cyklar','sin släkt','kaffe','the','bilar','krig','vetenskap','androider','stora shower','konflikter','debatter','vulkaner','heta källor','naturen',
                      'sina grannar','litteratur','slapstick','uteliv','växtlighet och grönska','kyla','vin','budgetarbete','%{idrott}','sig själva']
  PLANETKANSLOR = %w{ond ond välmenande hungrig god arg aggresiv gudalik hjälpsam glupsk ensam deprimerad spexig elak bossig manipulativ dominerande lömsk tystlåten mediterande}
  HAR = ['ett viktigt turistmål','ständigt regn','mycket jordbävningar','låg gravitation','hög gravitation','mycket hett klimat','mycket radioaktivitet',
         'fascinerande värmeväxlings system','köttätande propellerplantor','oceaner av attackfärg','mångmiljonpublik','naturliga raketväxter','inga rovdjur',
         'Flera solar, så att ljuset skiftar hela tiden och allt blir konstigt','många rovdjur','gigantiska maskar','geleaktig yta','många aktiva vulkaner','fantastiska vyer',
         'stora casinon','stora svampar','plötsliga starka skyfall','väldigt kort dygn','mystiska rester av en utdöd civilisation','ett planettäckande nätverk av stora kanaler',
         'hallucinogen atmosfär','ett maskhål till Jorden','fungerar inte strålar','märkliga underjordiska jäsprocesser','kort omloppstid','stora förekomster av gödningsmedel',
         'vacka solönedgångar','massor av sopor','oregelbunden bana','fluktuerande tid i olika zoner på planeten','gummiliknande mark',
         'Kvicksand','många fina vägar','gamla ointagbara fort','många månar','piratradiostation','en mörk och en ljust sida',
         'en ljus och en mörk sida', 'förändligt magnefält','ett väldigt, väldigt starkt magnefält','kryddor','mycket bördig jord',
         'lera','massor av gegga','tryckande atmosfär','hög temperatur','många myrar el träsk','moln av myggliknande varelser','rymdpirater','fuktig atmosfär',
         'årstider som är längre än en generation','flygande öar','många underjordiska floder']
  HAR_BEFOLKAD = ['gruvbrytning','kryptiskt alfabet','en planekonomi','för många hus','inte uppfunnit begreppet husnummer','många mammor','stor underjordisk fiskeindustri',
                  'inställsam befolkning','girig befolkning','otroligt rik befolkning','urfattig befolkning','bara slavar','viktiga bibliotek',
                  'en stor skogsindustri','linbanor istället för motorvägar','hårdhänta poliser',
                  'en stark militär','en stor flotta','en stor rymdstridsstyrka','en stark säkerhetstjänst','ingen yttrandefrihet',
                  'just nu en större festival','just nu landssorg','politiskt engagerad befolkning',
                  'massor av trafik','befolkning med många konstiga vanor',
                  'mycket vapentillverkning','en rik smyckesindustri','måste man ständigt le',
                  'bygger man dåliga bostäder','skickliga journalister',
                  'rövare','åldrad befolkning','tyraniska banker','viktiga kryddor','myrstacksliknande byggnader']
  HAR_BAST_ELLER_VARST = ['%{bast} glass', '%{bast} vin','%{bast} underhållning','%{bast} bröd','%{bast} mat','%{bast} tempererade bad','%{bast} massage','%{bast} musikproduktion',
                          '%{bast} godis','%{bast} raketbränsle','%{bast} mekaniker','%{bast} militär','%{bast} smaksinne','%{bast} ekologi','%{bast} öl','%{bast} rymdkrigsflotta',
                          '%{bast} litteratur','%{bast} cocktails','%{bast} rymdbaser','%{bast} rymdförsvar','%{bast} toaletter']
  NYANSER = %w(undermålig liberal sträng icke-existerande stenhård kaotisk stark annorlunda komplicerad)
  HAR_MYNDIGHETER = ['%{nyans} alkholpolitik','%{nyans} tullkontroll','%{nyans} byråkrati','%{nyans} trafikpolis','%{nyans} utbildning','%{nyans} regering','%{nyans} moral']
  AR = ['ett turistmål','osynlig','ihålig med ett spännande inre','olandningsbar','självlysande','farligt radioaktiv',
        'kraftigt nedsmutsad','skräpig','kall','en stor illusion','rastplats för rymdnomader',
        'tillhåll för rymdpirater','gjord av guld','en begravningsplats','dammig']
  AR_BEFOLKAD = ['ett handelscentrum','ett bildningscentrum','hemplanet till någon i gruppen','en monarki','ett furstdömme','en teokrati',
                 'gyttjig','täckt av gelatin','med i rymd-ping-pong (som ex boll)','överbefolkad','ett fängelse']
  HAR_AR = ['evolutionen racersnabb','många regnbågar','atmostfären narkotisk','inte döden fungerande längre','raketbränsle nästan omöjligt att få tag i']
  HAR_AR_BEFOLKAD = ['alla kaffeberoende','mutor det normala','man galen i gladiatorspel','alla grotesksnälla - Gulligullplanet','vapen förbjudna','smuggling viktigt',
                     'befolkningen är klädsamt tystlåten','folket vegetarianer','det många personrån','hög skatt på det mesta','teknik mer avvancerad än hästdroska förbjudet',
                     'sport viktigt','såpoperor populära','alla beroende av föryngringsdroger','språket omöjligt att förstå','pengar inte viktigt','bidrag viktigaste inkomstkällan',
                     'modet jätteviktigt','många ekologiskt medvetna']
  OVRIGT = ['Energin förvinner från planeten','Planten ligger lite fel i tiden','Planeten neutraliserar mutationer','Här rostar metall snabbt','Spådomar har en tendens att slå in här',
            'Allt rostar i atmosfären','Här blir drömmar verklighet','Här bränns böcker','Nya uppfinningar är förbjudna',
            'Här saknas gravitationen på vissa platser','Här kryllar det av små sjöar']
  OVRIGT_BEFOLKAD = ['Skratt är förbjudet','Sorg är förbjudet','Man bor i stora svampar','Här bränns böcker','Befolkningen har en konstig dialekt','Trummor är inne',
                     'Bra författare hyllas högst','Litteratur är väldigt viktigt',
                     'Alla förväntas föra dagbok','Det pågår ett viktigt val här','Det är tillåtet att låna pengar från framtida generationer','All planering sker på minst 100 år sikt']
  
  attr_accessor :name, :civilisation, :attributes, :befolkningar, :planettyp, :bem
  
  def initialize(scenario, bem = nil)
    @scenario = scenario
    @attributes = Array.new
    @befolkningar = Array.new
    
    @name = RandomName.planet
    @planettyp = self.get_planettyp
    if bem.present?
      @befolkningar << bem.name
    elsif rand(100) < 83
      @befolkningar << self.get_befolkning
    end
    while rand(100) < 10 # Fler befolkningar
      @befolkningar << self.get_befolkning
    end
    (rand(3)+1).times do
      @attributes << self.attribute
    end
#    puts 'PANG ' + @name
#    i = 0
#    caller.each do |call|
#      puts call.inspect
#      i += 1
#      break if i > 3
#    end
#    krasch
  end
  
  def to_a
    out = [@name]
    out << 'Typ: ' + @planettyp
    out << 'Befolkning: ' + self.befolkning
    out << 'Civilisation: ' + @civilisation.capitalize if @civilisation.present?
    out << 'Information: '
    @attributes.uniq.each do |attr|
      out << ' - ' + attr
    end
    return out
  end
  
  def to_s
    return self.to_a.join("\r\n")
  end  
  
  def befolkning
    return 'Obefolkad' if @befolkningar.blank?
    return @befolkningar.join(' och ')
  end
  
  def get_planettyp
    types  = PLANETTYPER
    type   = 'jordliknande planet' if rand(100) < 33
    type ||= types.sample
    type  = 'måne till en ' + type if rand(100) < 10
    type  = %w(stor jättestor liten jätteliten).sample + ' ' + type if rand(100) < 50
    type += ' med excentrisk bana' if rand(100) < 5
    type += ' med fina ringar' if rand(100) < 5
    return 'En ' + type
  end
  
  def attribute
    #  15 Krigsplats [Tab. 3]
    #  18 Mutagena effekter [Tab. 21]
    #  20 Livsmiljö [Tab. 20.7]
    #  24 Har en gigantisk härjande... [Tab. 16.2]
    #  25 Består av mycket [Tab. 13.3.1]
    #  29 Annat attribut [Tab. 20.6] ??? Vet inte hur det ska funka. Det är andra attributes på Bems inte en planet.
    #  31 En släkting till någon i gruppen bor här [Tab. 1.1]
    #  32 Enkönad befolkning [Tab. 1.2]

    #  81 Många övernaturliga varelser [Tab. 9.1]
    befolkad = @befolkningar.present? && @befolkningar.length > 0
    rnd = rand(132)
    if rnd < 2
      planet = @scenario.random_planet(self.name)
      if rand(100) < 50
#        xtr = %w(stort välkänt dolt hemligt viktigt vanligt krypterat)
        planet.attributes << "Har ett maskhål till #{self.name}"
        return "Har ett maskhål till #{planet.name}"
      end
      planet.attributes << "Har en portal till #{self.name}"
      return "Har en portal till  #{planet.name}"
    elsif rnd < 4 && befolkad
      tro = Bem.livsaskadning(@scenario)
      return 'Ont religiöst centrum där man dyrkar ' + @scenario.overnaturligt.ond_gud if tro == 'ond'
      return 'Religiöst centrum (' + tro + ')'
    end
    if rnd < 6 && befolkad
      musik = @scenario.musik.slumpa
      @bem.attributes << "Känd för sin #{musik}" if @bem.present?
      return "Känd för sin #{musik}" if rnd < 5
      return "Överallt hör man störande #{musik}" 
    end
    return "Stora fyndigheter av #{@scenario.rymdraket.material_hard}"         if rnd < 7
    return "Befolkningen kan i hemlighet PSI-förmågan #{@scenario.psi.slumpa}" if rnd < 8 && befolkad
    return "Har bubblande sjöar av #{@scenario.rymdraket.material_floating}"   if rnd < 9
    if rnd < 13
      planet = @scenario.random_planet(self.name)
      planet.attributes << "Är tvillingplanet till #{self.name}"
      return "Tvillingplanet till #{planet.name}"
    end
    return "Ibland regnar det #{@scenario.rymdraket.material_floating}" if rnd < 14
    if rnd < 16 && befolkad
      tro = Bem.livsaskadning(@scenario)
      return 'Är mitt uppe i en religiös helgdag åt ' + @scenario.overnaturligt.ond_gud if tro == 'ond'
      return 'Är mitt uppe i en religiös helgdag (' + tro + ')'
    end
    if rnd < 19 && befolkad
      things_to_love = Tabell.fyll(ALSKAT_OCH_HATAT, :musik => @scenario.musik.slumpa, :djur => @scenario.djur.slumpa(false), :idrott => @scenario.idrott.slumpa)
      texts = things_to_love.map{|h| 'Nästan alla hatar ' + h}
      texts.concat things_to_love.map{|h| 'Nästan alla älskar ' + h}
      love_hate = texts.sample
      @bem.attributes << love_hate if @bem.present?
      return love_hate
    end
    if rnd < 21 && befolkad
      planet = @scenario.random_planet(self.name)
      planet.attributes << "Har alltid haft folket på #{self.name} som fiender"
      if planet.bem.present? && @bem.present? && planet.bem.name != @bem.name
        planet.bem.attributes << "Har i alla tider alltid haft #{@bem.name} som fiender"
        @bem.attributes       << "Har alltid varit fientliga till #{planet.bem.name}"
      end
      return "Har traditionellt alltid varit fientliga till folket på #{planet.name}"
    end
    if rnd < 22 && befolkad
      if rand(100) < 50
        @bem.attributes << 'Tycker om att jaga vilda djur' if @bem.present?
        return 'Det förekommer en hel del jakt av alla vilda djur'
      end
      djur = @scenario.djur.slumpa(false)
      @bem.attributes << 'Tycker om jakt av ' + djur if @bem.present?
      return 'Det förekommer mycket jakt på ' + djur
    end
    if rnd < 23
      planet = @scenario.random_planet(self.name)
      krig = ['förödande krig','utnötningskrig','kärnvapenkrig','atombombskrig'].sample
      planet.attributes << "Var tidigare i ett #{krig} med #{self.name}"
      return "Har många radioaktiva glödande kratrar. Var tidigare i ett #{krig} med #{planet.name}."
    end
    if rnd < 25
      feelings = PLANETKANSLOR.dup
      feelings.concat ["känslosam (#{@scenario.annan_handelse.kanslor})","känslosam (#{@scenario.annan_handelse.kanslor})"]
      return "Själva planeten är en #{feelings.sample} intelligens."
    end
    if rnd < 26 && befolkad
      fobi = Person::FOBITYPER.sample
      @bem.attributes << 'Har fobi mot ' + fobi if @bem.present?
      return 'De flesta här har fobi mot ' + fobi
    end
    return "Är en idrottsplats för #{@scenario.idrott.slumpa}" if rnd < 27
    if rnd < 28 && befolkad
      idrott = @scenario.idrott.slumpa
      @bem.attributes << 'Traditionellt älskar dom ' + idrott if @bem.present?
      return 'De flesta här älskar ' + idrott
    end
    if rnd < 29
      monster = Monster.overnat_varelse(:scenario => @scenario, :ar_rymdskurk => true, :skp_bonus => rand(40)+rand(40)+rand(20))
      @scenario.add_npc monster
      return "Härjas av en #{monster.typ} som heter #{monster.name}"
    end
    return "Befolkningen har nyligen blivit #{Bem.estetik(@scenario)}"              if rnd < 30 && befolkad
    return "Många övernaturliga varelser (#{Monster.overnat_varelse(:scenario => @scenario, :stubb => true).typ})." if rnd < 31 && befolkad
    return "Planeten #{@scenario.rymdraket.attribut}"                               if rnd < 32
    return "Tillverkar #{@scenario.sak.slumpa(false)}"                              if rnd < 33 && befolkad
    return "Här råder brist på #{@scenario.sak.slumpa(false)}"                      if rnd < 34 && befolkad
    return "Har ett rymdraketsvarv som bygger #{@scenario.rymdraket.slumpa}"        if rnd < 35 && befolkad
    return "Har många försäljare som säljer #{@scenario.sak.slumpa(false)}"         if rnd < 36 && befolkad
    return "Okänt högkvarter för rymdskurken #{@scenario.rymdskurk.slumpa(:tillhall => "planeten #{self.name}").name}" if rnd < 37
    return "Gömställe för skurken #{@scenario.skurk.slumpa(:tillhall => "planeten #{self.name}").name}" if rnd < 38
    return "Befolkningen är #{@scenario.krig.parttyp}"                              if rnd < 39 && befolkad
    return "Majoriteten är #{@scenario.krig.nagra_ar}"                              if rnd < 40 && befolkad
    return "Har en ond ledare (#{@scenario.offer.ny_ledare(:is_ond => true).name})" if rnd < 41 && befolkad
    return "Har en ledare (#{@scenario.offer.ny_ledare.name}) som samlar på #{@scenario.sak.slumpa(false)}" if rnd < 42 && befolkad
    return "Revolt pågår. Orsak: #{@scenario.krig.krigsorsak}"                      if rnd < 43 && befolkad
    return "Har en fälla: #{@scenario.falla.text}"                                  if rnd < 44
    return "Hotas av krig. Orsak: #{@scenario.krig.krigsorsak}"                     if rnd < 45 && befolkad
    return "Här har gjorts en upptäckt: #{@scenario.upptackt.text}"                 if rnd < 46

    
    texts = ['Har intelligenta ' + @scenario.djur.slumpa(false), 'Har gigantiska ' + @scenario.djur.slumpa(false), 'Har urtidsfauna, bland annat ' + @scenario.djur.urtidsdjur(false),
             'Det kryllar av ' + @scenario.djur.insekt(false), 'Vattnet kryllar av ' + @scenario.djur.fisk(false)]
    # Har
    har = HAR.dup
    if befolkad
      har.concat HAR_BEFOLKAD
      if rand(100) < 50
        best = ['universums','galaxens','omgivande planeters','universums'].sample + ' ' + ['bästa','näst bästa','värsta','vackraste','tuffaste','märkligaste'].sample
        har.concat Tabell.fyll(HAR_BAST_ELLER_VARST, :bast => best)
      end
      nyans = NYANSER.sample
      har.concat Tabell.fyll(HAR_MYNDIGHETER, :nyans => nyans)
      texts.concat har.map{|h| 'Har ' + h}
    end
    # Är 
    ar = AR.dup
    if befolkad
      ar.concat AR_BEFOLKAD
    end
    texts.concat ar.map{|h| 'Är ' + h}
    
    # Här är
    har_ar = HAR_AR.dup
    if befolkad
      har_ar.concat HAR_AR_BEFOLKAD
    end
    texts.concat har_ar.map{|h| 'Här är ' + h}
    
    other = OVRIGT
    texts.concat other
    if befolkad
      other = OVRIGT_BEFOLKAD
      texts.concat other
    end
    
    res = texts.sample
    while @attributes.include? res
      res = texts.sample
    end
    return res
    # Och så ska alla med egen tabell in också
  end
  
  # Tabell 23.3 - Befolkning - Obefolkad kommer fram genom att man inte slår på den här tabellen
  def get_befolkning
    rnd = rand(100)
    kolonityp = KOLONITYPER.sample
    if rnd < 25
      @civilisation = @scenario.plats.historie_niva if rand(100) < 30
      return ["Människor","Människor","Människor","Människor",'Androider',"Robotar (mest #{Person::ROBOTAR.sample}robotar)"].sample
    elsif rnd < 50
      # Kolla så inte rasen redan är befolkning
      bem = @scenario.random_ras(nil,true)
      while @befolkningar.any?{ |befolkning| befolkning.include?(bem.name) }
        bem = @scenario.random_ras(nil,true)
      end
      @bem = bem
      @civilisation = @scenario.plats.historie_niva
      return @bem.name 
    elsif rnd < 65
      @bem = @scenario.ny_ras(true)
      @bem.attributes << ("Kommer ursprungligen från " + self.name)
      @bem.planet = self
      @civilisation = @scenario.plats.historie_niva
      return 'Ursprungsbefolkningen ' + @bem.name 
    elsif rnd < 70
      return "En #{kolonityp} från #{@scenario.plats.land}"
    elsif rnd < 75
      return "En #{kolonityp} från #{@scenario.plats.land_el_planet}"
    end
    return @scenario.krig.ras
  end
end 
