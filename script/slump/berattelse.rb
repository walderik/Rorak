# Gemensamt för alla huvuduppgifter som berättas som en liten historia
#
# Varje händelse har en egen klass med två sätt att slå fram den:
#   slumpa       Kort, för sidohändelser
#   berattelse   Lång, för huvuduppgiften. En lista med stycken
# Här finns listorna och metoderna som flera av berättelserna använder
#
# I texterna går det att använda alla luckor i Tabell#detalj och dessutom de här:
#   %{tid_sedan}                 När något hände, till exempel 'i går kväll'
#   %{frist}                     När tiden tar slut, till exempel 'vid nästa fullmåne'
#   %{syssla}                    Vad någon höll på med
#   %{antal}                     Ett tal mellan 2 och 100
#   %{var}                       Var något ligger, till exempel 'i Skottland'
#   %{plats}                     En hel plats från tabell 27
#   %{krigsmateriel}             Vapen från tabell 3.2.3
#   %{personen}                  En ny person i personlistan, med namn och yrke
#   %{personhon} %{personhenne}  Böjs efter den senaste personen
#   %{skurk} %{skurks}           Skurkens namn, det andra i genitiv
#   %{skurkhon} %{skurkhenne} %{skurkhons}  Böjs efter skurken
#   %{andra_skurken}             En helt annan skurk, med namn och yrke
# Stor bokstav i luckan ger stor bokstav i texten: %{Djur}
class Berattelse < Tabell
  CHANS_KRAV = 75 # Procents chans att skurken kräver något
  
  CHANS_KOMPLIKATION = 65 # Procents chans att något gör det hela krångligare
  
  TID_SEDAN = ['i natt','i går kväll','i morse','för tre dagar sedan','för exakt en vecka sedan','strax efter midnatt','mitt på ljusa dagen i går','förra torsdagen']
  
  SYSSLOR = ['matade %{flera_djur}','tränade %{idrott}','lyssnade på %{musik}','väntade på rymdbussen','vattnade sina %{vaxter}','letade efter livets mening','putsade %{sak}',
             'köade för att köpa glass','läste kvällstidningen','fotograferade %{insekter}','rastade %{djur}','bråkade med %{nagon}','dansade ensam i månskenet',
             'försökte laga sin rymdraket','åt middag med %{nagon}']
  
  # Hur kravet kommer fram
  KRAVET_KOMMER = ['Kravet kom via radio, mitt i ett program med %{musik}','Kravet stod skrivet på sidan av %{djur}','Kravet kom i ett telegram med mottagaravgift',
                   'Kravet lästes upp av en %{robot}robot, som sedan självförstördes','Kravet var ristat i en platta av %{material}',
                   'Kravet var ihopklistrat av bokstäver från en tidskrift om %{idrott}']
  
  # De här kraven får två riktiga stavfel
  KRAVET_KOMMER_FELSTAVAT = ['Kravet syntes i går på natthimlen, med två stavfel','Kravet var skrivet på en skrivmaskin av %{djur}, med två stavfel']
  
  # Vad skurken skriver. Texten är skurkens egna ord
  KRAV = ['Jag vill ha %{antal} ton %{material}','Utropa mig till kejsare över %{land}','Förbjud %{musik} för alltid','Gruppen skall möta mig i en tävling i %{idrott}',
          'Ge mig tillbaka %{min_stulna_sak}','Res en staty av mig på varje torg i universum','Jag vill ha %{antal} friska %{flera_djur}','Jag vill ha gruppens rymdraket',
          'Berätta hemligheten bakom %{magi}','Jag kräver en offentlig ursäkt från %{nagon}','Jag vill ha en tidsmaskin som är inställd på %{tid}','Ge mig alla räknestickor i hela %{land}']
  
  FRISTER = ['i morgon vid midnatt','om tre dagar','vid nästa fullmåne','om exakt 77 timmar','så fort timglaset har runnit ut','när nästa rymdbuss går','på söndag efter kyrkkaffet']
  
  # Det som vaktar skurkens tillhåll
  VAKTER = ['%{soldater}','%{djur}','%{monster}','tolv %{robot}robotar','en fälla med %{stralar}','ett lås som bara öppnas med %{musik}','en dörr utan handtag, gjord av %{material}',
            'hungriga %{flera_djur}','ingen alls, vilket borde göra hjältarna misstänksamma']
  
  # Inledningen till komplikationen
  PROBLEM = ['Det finns ett problem','Så enkelt är det förstås inte','Det finns en hake','Det är något som inte stämmer','Hjältarna vet inte hela sanningen']
  
  # Det som gör det hela krångligare, oavsett vad som har hänt
  KRANGEL_ALLMANT = ['Polisen misstänker gruppen','Den enda som kan visa vägen talar bara på vers','Gruppens karta är ritad av %{nagon} och stämmer bara på tisdagar',
                     'Gruppens rymdraket vägrar att starta utan %{sak}','%{Personen} följer efter gruppen överallt och skriver upp allt som går fel',
                     'Gruppens telefon är avlyssnad av %{soldater}','Allt som gruppen behöver finns i samma affär, och den är stängd för semester',
                     '%{Personen} påstår sig ha löst alltihop redan och vill ha betalt',
                     'Gruppen har fått fel adress, och på den rätta bor %{nagon} som inte vill bli störd',
                     'En byråkrat kräver att gruppen fyller i en blankett i %{antal} exemplar innan den får göra något alls',
                     '%{Personen} är övertygad om att vara den utvalde hjälten och går före in i varje fara',
                     'Någon har satt upp affischer med gruppens porträtt och ordet "EFTERLYSTA"',
                     '%{Personen} har utgett sig för att vara en av hjältarna och har tagit emot belöningen i förskott',
                     'Någon i gruppen har råkat ut för %{stralar} och minns bara sin barndom',
                     'Det pågår en strejk, och varken rymdbussar, telefoner eller elektronhjärnor fungerar',
                     'En rivaliserande hjältegrupp, ledd av %{personen}, har tagit sig an samma uppdrag och ligger steget före',
                     'Någon i gruppen har blivit allergisk mot %{material}','Gruppens rymdraket har fått böter för felparkering och är bortbogserad %{var}',
                     '%{Flera_djur} har flyttat in i gruppens rymdraket och vägrar att lämna den',
                     '%{Personen} är upp över öronen förälskad i en av hjältarna och dyker upp i de sämsta ögonblicken',
                     'Elektronhjärnan som skulle räkna ut svaret har börjat skriva dikter i stället',
                     'Den viktigaste ledtråden är tatuerad på ryggen på %{personen}, som är mycket blyg',
                     'Brevet med de viktiga upplysningarna har gått till %{tid} av misstag',
                     'Myndigheterna har utsett %{personen} till ledare för alltihop, och %{personhon} är livrädd för beslut',
                     'Det är karneval, och alla är utklädda till %{flera_djur}','Någon har bytt ut gruppens utrustning mot %{antal} likadana lådor med %{vatska}',
                     'Tiden går dubbelt så fort här som överallt annars','Hjältarna har druckit något som gör att de måste tala sanning fram till midnatt',
                     'Den som kan hjälpa till kräver att först bli besegrad i %{idrott}','%{Personen} har all information som behövs, men säljer den bara en mening i taget',
                     'Alla inblandade heter likadant','%{Gud} har tagit parti, men ingen vet för vem',
                     'Gruppens rika välgörare, %{personen}, har gått i konkurs och vill ha tillbaka allt som gruppen har fått','Tolken översätter fel med flit',
                     'Radion rapporterar direkt om allt som gruppen gör, några minuter innan de gör det','Den enda vägen går genom %{land}, där hjältar är förbjudna i lag',
                     'En förbannelse gör att allt som gruppen rör vid luktar %{vatska}',
                     'Den sista som försökte lösa det här var %{personen}. %{Personhon} sitter numera och väver korgar och svarar inte på frågor',
                     'Det finns två som ser exakt likadana ut, och bara den ena talar sanning',
                     'Det krävs ett lösenord, och det enda som någon minns är att det handlar om %{djur}','Gruppen har lovat att inte använda våld, och löftet är inspelat',
                     'En orkester som bara spelar %{musik} har bestämt sig för att skriva en visa om gruppen och följer med överallt']
  
  # Det som gör det hela krångligare när det finns en skurk
  KRANGEL_SKURK = ['Någon som gruppen litar på arbetar i hemlighet för skurken','%{Nagon} är också på jakt efter skurken och vill komma först',
                   'Skurken har lämnat över allt till en medhjälpare, som inte har läst instruktionerna','Alla som kommer i närheten av tillhållet fylls av %{kansla}',
                   'Skurken har en exakt kopia av sig själv, och kopian vet inte om att den är en kopia',
                   'Skurken är släkt med någon i gruppen och vill bjuda på middag först','Skurken har redan ångrat sig, men vågar inte säga det till sina hantlangare',
                   '%{Personen} är skurkens livvakt och har aldrig förlorat en match i %{idrott}','Skurken har förberett en flyktväg till %{tid}',
                   'Skurken är mycket populär bland vanligt folk, och ingen vill höra ett ont ord om %{skurkhenne}',
                   'Skurken har ett intyg från %{gud} om att allt är tillåtet','Hela tillhållet är en kuliss. Det riktiga tillhållet ligger %{var}',
                   'Skurken lyder i hemlighet order från en annan skurk, %{andra_skurken}','Skurken har köpt polisen, domstolen och väderleksrapporten',
                   '%{Personen} har varit gift med skurken och vet allt om %{skurkhenne}, men vill ha %{sak} för att berätta',
                   'Skurken sänder ut %{stralar} runt tillhållet, så att alla som närmar sig glömmer varför de kom',
                   'Skurken kan bara besegras med %{sak}, och det finns bara ett enda exemplar kvar. Det ägs av %{personen}',
                   'Skurken kan förvandla sig till %{djur} och gör det så fort det blir bråk',
                   'Skurkens hantlangare är mycket trevliga och lider av dåligt samvete, men behöver lönen',
                   'Skurkens hantlangare har gått ut i strejk och erbjuder gruppen att ta över jobbet',
                   'Skurken har lärt sig gruppens alla svagheter av %{personen}, som en gång var deras vän',
                   'Skurken är redan död, men har lämnat efter sig mycket noggranna instruktioner',
                   'Skurken har en sköldpadda som heter Gullan, och den som skadar den får hela universum emot sig','Skurken är egentligen två personer som turas om',
                   'Skurken ligger i krig med en annan skurk, %{andra_skurken}, och gruppen hamnar mitt emellan',
                   'Skurken skickar blommor och vänliga brev till gruppen varje dag, och i varje kuvert ligger det frön till %{vaxter}','Om skurken blir gripen exploderar %{land}',
                   'Skurken är bara ett barn, och föräldrarna vägrar att tro på det','Skurken har bjudit in pressen för att visa upp sitt mästerverk %{frist}',
                   'Skurken har PSI-kraften %{psi} och använder den helt utan att skämmas','Skurken har tagit gruppens favoritkrog som gisslan',
                   'Skurken har en domedagsmaskin som drivs med %{vatska}, och den har börjat ticka av sig själv',
                   'Skurken vill egentligen bli stoppad och lämnar ledtrådar överallt, men de är alldeles för svåra',
                   'Skurken tror att gruppen är inhyrda skådespelare och vägrar att ta hoten på allvar',
                   'Den gripne visar sig vara en %{robot}robot som ser ut som skurken. Den riktiga skurken är kvar i tillhållet']
  
  # Vad tjuven har gjort med det som skurken vill ha tillbaka. %{den} är det stulna och %{tjuvhon} är tjuven
  TJUVGODS = ['%{Tjuvhon} har gömt %{den} %{var}','%{Tjuvhon} har redan sålt %{den} till %{nagon}','%{Tjuvhon} har %{den} i en låda under sängen','%{Tjuvhon} tycker att %{den} var %{tjuvhons} från början',
              '%{Tjuvhon} använder %{den} varje dag och vill inte lämna tillbaka %{den}','%{Tjuvhon} ångrar sig, men vågar inte erkänna','%{Tjuvhon} har tappat bort %{den} %{var}',
              '%{Tjuvhon} har bytt bort %{den} mot %{sak}']
  
  def initialize(scenario)
    super(scenario)
    @ord = Hash.new # Orden som hör till just den här berättelsen
  end
  
  # Gör en lista med stycken av delarna i en berättelse. Delar som är nil hoppas över
  def historia(delar)
    # Radbrytningen först gör att utskriften börjar på ett nytt stycke
    return delar.compact.each_with_index.map{|stycke, i| (i == 0 ? '' : "\n") + stycke}
  end
  
  # Gör ett stycke av några texter. Luckorna fylls i och varje text blir en egen mening. Texter som är nil hoppas över
  def stycke(texter)
    return texter.compact.map{|text| self.mening(self.fyll(text))}.join(' ')
  end
  
  # Citat som redan har skiljetecken får ingen punkt till, och bisatser som slutar med komma får punkt i stället
  def mening(text)
    text = text.strip.chomp(',')
    return text =~ /[.!?]"\z/ ? Tabell.stor(text.strip) : super(text)
  end
  
  # Nollställer berättelsen och bestämmer vem som är skurk
  def ny_berattelse(skurk = nil)
    @stulet = nil
    @skurk  = skurk
    @ord    = Hash.new
    @ord.update(:skurk => skurk.name, :skurks => Tabell.genitiv(skurk.name), :skurkhon => skurk.han_hon,
                :skurkhenne => skurk.han_hon == 'hon' ? 'henne' : 'honom', :skurkhons => skurk.han_hon == 'hon' ? 'hennes' : 'hans') if skurk
  end
  
  # 'Bakom det hela ligger skurken Kalle Svensson, rymdpirat'
  def skurken
    return "Bakom det hela ligger skurken #{@skurk.name}#{self.skurkens_yrke}"
  end
  
  # Yrket som en bisats efter namnet, med liten bokstav
  def skurkens_yrke
    return '' if @skurk.yrke.blank?
    yrke = @skurk.yrke.sub(/\A[[:upper:]](?=[[:lower:]])/){|c| c.downcase}.sub('galactic', 'Galactic')
    return ", #{yrke}"
  end
  
  # Skurkens tillhåll och vem som vaktar det. Listan är tom om skurken inte har något tillhåll
  def tillhallet
    return [] if @skurk.nil? || @skurk.tillhall.blank?
    # Några tillhåll börjar med en preposition: 'under en sjö', 'tillsammans med ...'
    return [(@skurk.tillhall =~ /\A(under|bakom|tillsammans|i|på) / ? 'Skurken gömmer sig ' : 'Skurkens tillhåll är ') + @skurk.tillhall,
            "Stället vaktas av #{VAKTER.sample}"]
  end
  
  # Det som gör det hela krångligare. Blir nil om allt är så enkelt som det verkar
  def komplikation(egna = [])
    return nil if rand(100) >= CHANS_KOMPLIKATION
    alla = @skurk ? KRANGEL_ALLMANT + KRANGEL_SKURK : KRANGEL_ALLMANT
    # De egna är få men passar bäst till historien, så de får en större chans än de annars skulle ha
    return self.stycke([PROBLEM.sample, (rand(100) < 40 && egna.present? ? egna : alla).sample])
  end
  
  # Vad skurken kräver och vad som händer annars. Inte alla skurkar kräver något
  def kravet(annars, kraven = KRAV)
    return nil if rand(100) >= CHANS_KRAV
    krav = "#{self.fyll(kraven.sample)}! Tiden går ut #{FRISTER.sample}. Annars #{self.fyll(annars.sample)}."
    kommer = (KRAVET_KOMMER + KRAVET_KOMMER_FELSTAVAT).sample
    krav = self.felstava(krav) if KRAVET_KOMMER_FELSTAVAT.include?(kommer)
    return "#{self.stycke([self.fyll(kommer)]).chomp('.')}: \"#{krav}\""
  end
  
  # Byter plats på två bokstäver i några av orden. Namn och korta ord får vara som de är
  def felstava(text, antal = 2)
    ord = text.split(' ')
    platser = ord.each_index.select{|i| ord[i] =~ /\A[[:lower:]]{5,}[.!]?\z/ && ord[i][1] != ord[i][2]}
    platser.sample(antal).each{|i| ord[i] = ord[i][0] + ord[i][2] + ord[i][1] + ord[i][3..-1]}
    return ord.join(' ')
  end
  
  # Vem som stal det som skurken vill ha tillbaka, så att spelledaren slipper hitta på det
  def tjuven
    return nil if @stulet.nil?
    tjuv = self.ny_tjuv("#{Tabell.genitiv(@skurk.name)} #{@stulet}")
    @ord[:tjuvhon]  = tjuv.han_hon
    @ord[:tjuvhons] = tjuv.han_hon == 'hon' ? 'hennes' : 'hans'
    return self.stycke(["Det var #{self.namn_och_yrke(tjuv)} som stal #{@ord[:skurks]} #{@stulet}", self.fyll(TJUVGODS.sample)])
  end
  
  def ny_tjuv(stulet)
    return @scenario.ny_person(:yrke => @scenario.upptackt.persontyp, :attributes => ["Har stulit #{stulet}"])
  end
  
  def namn_och_yrke(person)
    return person.yrke.blank? ? person.name : "#{person.name} (#{person.yrke.sub(/\A[[:upper:]](?=[[:lower:]])/){|c| c.downcase}})"
  end
  
  # Något som skurken har blivit av med: 'min stulna värmeugn' eller 'mitt stulna ekolod'
  def min_stulna_sak
    sak = @scenario.sak.verktyg(false)
    ett = sak =~ /\Aett /
    @stulet = sak.sub(/\A(en|ett) /, '')
    @ord[:den] = ett ? 'det' : 'den'
    return "#{ett ? 'mitt' : 'min'} stulna #{@stulet}"
  end
  
  # En ny person som är med i berättelsen. uppgift hamnar under Information i personlistan
  def ny_inblandad(uppgift = 'Inblandad i huvuduppgiften', options = Hash.new)
    person = @scenario.ny_person({:yrke => @scenario.upptackt.persontyp, :attributes => [uppgift]}.merge(options))
    @ord[:personhon]    = person.han_hon
    @ord[:personhenne]  = person.han_hon == 'hon' ? 'henne' : 'honom'
    @ord[:personhennes] = person.han_hon == 'hon' ? 'hennes' : 'hans'
    return person
  end
  
  # Luckorna som bara finns i berättelserna
  def detalj(lucka)
    return Tabell.stor(self.detalj(lucka.to_s.sub(/\A./){|c| c.downcase}.to_sym).to_s) if lucka =~ /\A[[:upper:]]/
    return @ord[lucka] if @ord[lucka].present?
    case lucka
    when :andra_skurken  then return self.namn_och_yrke(@scenario.skurk.slumpa)
    when :antal          then return (rand(99) + 2)
    when :en_tjuv        then return self.namn_och_yrke(self.ny_tjuv("allt som #{@skurk.name} hade stulit"))
    when :frist          then return FRISTER.sample
    when :gud            then return super(lucka).sub(/,.*/, '') # Bara namnet, titeln blir för lång mitt i en mening
    when :krigsmateriel  then return @scenario.krig.krigsmateriel
    when :min_stulna_sak then return self.min_stulna_sak
    when :personen       then return self.namn_och_yrke(self.ny_inblandad)
    when :plats          then return @scenario.plats.slumpa
    when :raketattribut  then return @scenario.rymdraket.attribut
    when :syssla         then return self.fyll(SYSSLOR.sample)
    when :tid_sedan      then return TID_SEDAN.sample
    when :var            then return @scenario.plats.var
    end
    return super(lucka)
  end
end
