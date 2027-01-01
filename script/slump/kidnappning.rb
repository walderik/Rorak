# Kidnappning som huvuduppgift, berättad som en liten historia. Offret kommer från tabell 1 i offer.rb
#
# Historien har fem delar: upptakten, hur det gick till, kravet, ledtråden och ibland en komplikation
#
# I texterna går det att använda alla luckor i Tabell#detalj och dessutom de här, som handlar om just den här kidnappningen:
#   %{offer}                     Offrets namn, eller stadens eller planetens namn
#   %{vad}                       Det som är borta, till exempel 'allt vatten'
#   %{hon} %{henne} %{hennes}    Böjs efter offret: hon, han, den, det eller de
#   %{skurk} %{skurks}           Skurkens namn, det andra i genitiv
#   %{tid_sedan}                 När det hände
class Kidnappning < Tabell
  CHANS_KRAV = 75 # Procents chans att skurken kräver något
  
  CHANS_KOMPLIKATION = 65 # Procents chans att något gör det hela krångligare
  
  # De sorters offer som består av människor eller andra varelser som kan tänka själva
  LEVANDE = [:person, :invanare, :befolkning, :foraldrar]
  
  TID_SEDAN = ['i natt','i går kväll','i morse','för tre dagar sedan','för exakt en vecka sedan','strax efter midnatt','mitt på ljusa dagen i går','förra torsdagen']
  
  SYSSLOR = ['matade %{flera_djur}','tränade %{idrott}','lyssnade på %{musik}','väntade på rymdbussen','vattnade sina %{vaxter}','letade efter livets mening','putsade %{sak}',
             'köade för att köpa glass','läste kvällstidningen','fotograferade %{insekter}','rastade %{djur}','bråkade med %{nagon}','dansade ensam i månskenet',
             'försökte laga sin rymdraket','åt middag med %{nagon}']
  
  # Hur berättelsen börjar. En lista för varje sorts offer
  UPPTAKTER = {
    :person => ['%{offer} sågs senast %{tid_sedan}, när %{hon} %{syssla} %{var}. Sedan dess är %{hon} spårlöst borta',
                '%{offer} skulle bara gå ut och köpa %{sak}. Det var %{tid_sedan}, och %{hon} har inte kommit hem än',
                '%{offer} %{syssla} %{var} när allt plötsligt blev svart. När ljuset kom tillbaka var %{hon} borta',
                'Dörren står öppen, teet är kallt och radion spelar %{musik} för ett tomt rum. %{offer} har blivit bortrövad %{var}',
                'Gruppen får ett telegram mitt i natten: "HJÄLP STOPP DE ÄR HÄR STOPP". Det är från %{offer}, som %{syssla} %{var} när %{hon} försvann',
                '%{offer} hade just ringt för att berätta något mycket viktigt när samtalet bröts av ett skrik. Det var %{tid_sedan}'],
    :stad => ['Brevbäraren som skulle till %{offer} i morse hittade bara ett stort hål i marken. Hela staden är borta, med alla husen',
              'Tåget till %{offer} kom fram i tid, men det gjorde inte staden. Där den låg finns nu bara en slät yta av %{material}',
              '%{Tid_sedan} slutade %{offer} att finnas på kartan. Alla hus, alla gator och alla invånare är stulna',
              'En bonde utanför %{offer} vaknade av att utsikten hade blivit bättre. Någon har stulit hela staden'],
    :invanare => ['Kaffet står fortfarande varmt på borden i %{offer}, men det finns ingen som dricker det. Alla som bor i staden är borta',
                  'Telefonerna ringer i %{offer}, men ingen svarar. Alla invånare försvann %{tid_sedan}',
                  'En handelsresande kom till %{offer} för att sälja %{sak} och hittade bara %{flera_djur} på gatorna. Alla som bor där har blivit bortförda',
                  'I %{offer} står bilarna kvar mitt i korsningarna med motorn igång. Varenda invånare blev bortrövad %{tid_sedan}'],
    :befolkning => ['En handelsraket landade på planeten %{offer} och möttes av total tystnad. Hela befolkningen, som är på %{niva}, är borta',
                    'Planeten %{offer} svarar inte på anrop. Husen står tomma, bara %{flera_djur} rör sig mellan dem. Befolkningen, som är på %{niva}, blev bortförd %{tid_sedan}',
                    'Det sista som hördes från planeten %{offer} var %{musik} på alla radiofrekvenser. Sedan blev det tyst. Någon har tagit hela befolkningen, som är på %{niva}'],
    :planet => ['Astronomerna riktade sina teleskop mot planeten %{offer} %{tid_sedan} och såg ingenting alls. Planeten är inte förstörd. Den är stulen',
                'Rymdbussen till planeten %{offer} har kört runt i tomma rymden i flera timmar. Chauffören vägrar att tro det, men någon har tagit hela planeten',
                'Månen som brukade kretsa runt planeten %{offer} driver nu omkring och ser vilsen ut. Planeten blev bortförd %{tid_sedan}'],
    :varde => ['På planeten %{offer} vaknade man i morse och märkte att något fattades. %{Vad} på hela planeten är borta',
               'Nyheterna från planeten %{offer} är korta och panikslagna. %{Vad} på planeten försvann %{tid_sedan}',
               'Regeringen på planeten %{offer} säger att läget är under kontroll. Det är det inte. %{Vad} där har blivit stulet, ända till sista biten'],
    :fordon => ['Trafiken på planeten %{offer} är lugnare än någonsin. Alla fordon på planeten blev stulna %{tid_sedan}',
                'På planeten %{offer} går alla till fots i dag. Någon har tagit varenda bil, rymdraket och trehjuling'],
    :foraldrar => ['Barnen på planeten %{offer} vaknade i morse utan sina föräldrar. Till att börja med var det ganska trevligt, men nu är godiset slut',
                   'På planeten %{offer} har barnen tagit över regeringen. De hade inget val, för alla föräldrar blev bortförda %{tid_sedan}']
  }
  
  # Hur det gick till med en ensam person
  HUR_PERSON = ['En hejduk utklädd till %{nagon} lockade med sig %{henne} in i en väntande rymdraket','Ett nät av %{material} föll ner från taket, och sedan gick allt mycket fort',
                '%{Hon} fick ett vackert paket med posten. I paketet låg %{sak} och en hel del sömngas','%{Hon} träffades av %{stralar} och bars bort i en säck',
                'Någon hade lagt ut ett spår av karameller, och %{hon} följde det rakt in i en bur av %{material}','%{Hon} blev hypnotiserad av %{djur} och gick med helt frivilligt',
                'En lucka i golvet öppnades med hjälp av %{magi}','%{Hon} blev bjuden på ett glas %{vatska} av %{nagon} och somnade på fläcken',
                'En %{robot}robot bad om hjälp med att hitta vägen och bar sedan iväg med %{henne} under armen','%{Hon} vann första pris i ett lotteri. Priset var en resa, men bara dit']
  
  # Hur det gick till med många varelser på en gång
  HUR_MANGA = ['Alla blev bjudna på en gratis konsert med %{musik}. Konserthuset visade sig vara en rymdraket','En röst i radion hypnotiserade alla och bad dem att ställa sig på led',
               'Alla fick ett brev om att de hade ärvt %{sak} och bara behövde komma och hämta arvet','Det delades ut gratis glass, och i glassen fanns %{vatska}',
               'En armé av %{soldater} gick från dörr till dörr och bad mycket artigt alla att följa med']
  
  # Hur det gick till med saker och platser
  HUR_SAKER = ['Tusentals dresserade %{flera_djur} bar bort alltihop, bit för bit','En armé av %{soldater} skruvade isär allting och packade ner det i numrerade lådor',
               'Alltihop såldes av misstag av en tjänsteman, som trodde att han skrev under en beställning på gem','Någon hade målat av alltihop på en jättelik kuliss, så det dröjde innan stölden märktes']
  
  # Passar på allt som är för stort för en säck
  HUR_STORT = ['En gigantisk rymdraket som %{raketattribut} sänkte sig ur molnen och sög upp %{alltihop}','%{Stralar} krympte %{alltihop} tills allt fick plats i en tändsticksask',
               'Ett hål till en annan dimension öppnades med hjälp av %{magi} och stängdes lika snabbt igen','Tiden stannade i en timme, och när den startade igen var det redan för sent']
  
  # Vad skurken vill. Texten 'Kalle Svensson ...'
  VILL_LEVANDE = ['tänker offra %{henne} till %{gud}','behöver arbetskraft till en hemlig gruva för %{material}','vill ha publik när %{skurkhon} framför %{musik}',
                  'vill testa vad som händer när man utsätter någon för %{stralar}','tänker byta ut %{henne} mot en exakt kopia som är %{robot}robot',
                  'behöver någon att spela %{idrott} mot','är ensam och vill ha sällskap, men vet inte hur man frågar','tror att %{hon} går att träna upp till %{soldater}',
                  'vill tvinga fram en hemlighet om %{mytisk_plats}']
  
  VILL_SAKER = ['tänker smälta ner alltihop och göra en staty av sig själv','samlar på sådant och saknade just det här','vill sälja alltihop till högstbjudande på en auktion %{var}',
                'vill bevisa för %{nagon} att det går','har slagit vad med en annan skurk','behöver %{henne} som delar till ett vapen som skjuter %{stralar}',
                'tänker ge bort %{henne} i present till %{gud}','tycker att %{hon} passar bättre hemma i vardagsrummet']
  
  VILL_ALLA = ['vill hämnas på gruppen för en gammal oförrätt','vill att hela universum äntligen skall veta vem %{skurkhon} är','lyder order från någon som är mycket värre',
               'påstår sig göra det för universums bästa, och kan ha rätt']
  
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
  
  ANNARS_LEVANDE = ['förvandlas %{hon} till %{flera_djur_eller_ett}','skickas %{hon} till %{tid}, enkel resa','får %{hon} lyssna på %{musik} i all evighet',
                    'säljs %{hon} till en cirkus','matas %{flera_djur} med %{henne}']
  
  ANNARS_SAKER = ['sprängs alltihop','skickas alltihop till %{tid}, enkel resa','sänks alltihop i %{vatska}','säljs alltihop som souvenirer']
  
  # Det som ligger kvar på platsen och visar vägen
  LEDTRADER = ['På platsen ligger %{sak} med en etikett från affären närmast skurkens tillhåll','På marken finns fläckar av %{vatska}, och de leder åt rätt håll',
               'En av hejdukarna har tappat en dagbok, full av klagomål på maten i tillhållet','I en papperskorg ligger en karta där någon har skrivit "HIT SKALL VI INTE" med stora bokstäver',
               'Spår av %{material} visar vilken väg de tog','Ett halvt vykort med texten "Hälsningar från skurken" har fastnat i en buske',
               'Någon har glömt ett kvitto på rep, säckar och %{sak}, med leveransadress','%{Djur} på platsen såg allt och kan peka ut riktningen, om den får mat',
               'En räknesticka med %{skurks} initialer ligger kvar. Den är inställd på avståndet till tillhållet']
  
  VAKTER = ['%{soldater}','%{djur}','%{monster}','tolv %{robot}robotar','en fälla med %{stralar}','ett lås som bara öppnas med %{musik}','en dörr utan handtag, gjord av %{material}',
            'hungriga %{flera_djur}','ingen alls, vilket borde göra hjältarna misstänksamma']
  
  # Inledningen till komplikationen
  PROBLEM = ['Det finns ett problem','Så enkelt är det förstås inte','Det finns en hake','Det är något som inte stämmer','Hjältarna vet inte hela sanningen']
  
  # Det som gör det hela krångligare
  KRANGEL_PERSON = ['Skurken har tagit fel person. Det var egentligen %{nagon} som skulle ha försvunnit','%{Hon} har börjat trivas och vill inte bli räddad',
                    '%{Hon} har planerat alltihop själv','Den som sitter fången är en förklädd android. Var den riktiga är vet ingen',
                    '%{Hon} har redan rymt, men gått vilse %{var}']
  
  KRANGEL_MANGA = ['Ungefär hälften har börjat trivas och vill inte bli räddade','En av de bortförda är skurkens spion','De bortförda har valt en egen ledare, som är värre än skurken',
                   'En enda blev kvar, %{nagon}, och ingen tror på vad den berättar']
  
  KRANGEL_SAKER = ['Det som gruppen hittar först är en förfalskning av %{material}','%{En_tjuv} har redan stulit alltihop från skurken','Ägarna har hunnit få ut på försäkringen och vill helst inte ha tillbaka något']
  
  KRANGEL_ALLA = ['Polisen misstänker gruppen','Någon som gruppen litar på arbetar i hemlighet för skurken','%{Nagon} är också på jakt efter skurken och vill komma först',
                  'Skurken har lämnat över allt till en medhjälpare, som inte har läst instruktionerna','Den enda som kan visa vägen talar bara på vers',
                  'Alla som kommer i närheten av tillhållet fylls av %{kansla}','Kidnappningen var bara en avledande manöver. Under tiden försvann %{sak} från ett museum']
  
  # Vad tjuven har gjort med det som skurken vill ha tillbaka. %{den} är det stulna och %{tjuvhon} är tjuven
  TJUVGODS = ['%{Tjuvhon} har gömt %{den} %{var}','%{Tjuvhon} har redan sålt %{den} till %{nagon}','%{Tjuvhon} har %{den} i en låda under sängen','%{Tjuvhon} tycker att %{den} var %{tjuvhons} från början',
              '%{Tjuvhon} använder %{den} varje dag och vill inte lämna tillbaka %{den}','%{Tjuvhon} ångrar sig, men vågar inte erkänna','%{Tjuvhon} har tappat bort %{den} %{var}',
              '%{Tjuvhon} har bytt bort %{den} mot %{sak}']
  
  # Hela historien som en lista med stycken
  def slumpa
    text, singular, @sort, objekt = @scenario.offer.offer
    @skurk = @scenario.skurk.slumpa
    @stulet = nil
    @levande = LEVANDE.include?(@sort)
    self.satt_ord(text, objekt)
    stycken = [self.upptakt(objekt), self.hur_det_gick_till, self.kravet, self.sparen, self.komplikation, self.tjuven].compact
    # Radbrytningen först gör att utskriften börjar på ett nytt stycke
    stycken = stycken.each_with_index.map{|stycke, i| (i == 0 ? '' : "\n") + stycke}
    return stycken + @scenario.vittne.slumpa(:kidnappning, @skurk)
  end
  
  # Orden som hör till just den här kidnappningen
  def satt_ord(text, objekt)
    @ord = {:offer => objekt.respond_to?(:name) ? objekt.name : objekt, :vad => text[/\A(Allt.*?) på planeten/, 1].to_s,
            :skurk => @skurk.name, :skurks => Tabell.genitiv(@skurk.name), :skurkhon => @skurk.han_hon}
    hon = case @sort
          when :person        then objekt.han_hon
          when :stad, :planet then 'den'
          when :varde         then 'det'
          else 'de'
          end
    @ord[:hon]    = hon
    @ord[:henne]  = {'hon' => 'henne', 'han' => 'honom', 'de' => 'dem', 'den' => 'den', 'det' => 'det'}[hon]
    @ord[:hennes] = {'hon' => 'hennes', 'han' => 'hans', 'de' => 'deras', 'den' => 'dess', 'det' => 'dess'}[hon]
    @ord[:alltihop] = @levande ? 'allihop' : 'alltihop'
    @ord[:niva]   = @scenario.plats.niva(objekt.civilisation) if @sort == :befolkning
  end
  
  # Hur det upptäcktes
  def upptakt(objekt)
    texter = [self.fyll(UPPTAKTER[@sort].sample)]
    texter << "#{Tabell.stor(objekt.han_hon)} är #{objekt.relation}" if @sort == :person && objekt.relation.present?
    return self.stycke(texter)
  end
  
  # Hur det gick till, vem som gjorde det och varför
  def hur_det_gick_till
    hur  = {:person => HUR_PERSON}[@sort] || (@levande ? HUR_MANGA : HUR_SAKER) + HUR_STORT
    vill = (@levande ? VILL_LEVANDE : VILL_SAKER) + VILL_ALLA
    return self.stycke([self.fyll(hur.sample), "Bakom det hela ligger skurken #{@skurk.name}#{self.skurkens_yrke}",
                        "#{Tabell.stor(@skurk.han_hon)} #{self.fyll(vill.sample)}"])
  end
  
  # Yrket som en bisats efter namnet, med liten bokstav
  def skurkens_yrke
    return '' if @skurk.yrke.blank?
    yrke = @skurk.yrke.sub(/\A[[:upper:]](?=[[:lower:]])/){|c| c.downcase}.sub('galactic', 'Galactic')
    return ", #{yrke}"
  end
  
  # Vad skurken kräver och vad som händer annars. Inte alla skurkar kräver något
  def kravet
    return nil if rand(100) >= CHANS_KRAV
    annars = @levande ? ANNARS_LEVANDE : ANNARS_SAKER
    krav = "#{self.fyll(KRAV.sample)}! Tiden går ut #{FRISTER.sample}. Annars #{self.fyll(annars.sample)}."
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
  
  # Ledtråden och vart den leder
  def sparen
    texter = [self.fyll(LEDTRADER.sample)]
    if @skurk.tillhall.present?
      # Några tillhåll börjar med en preposition: 'under en sjö', 'tillsammans med ...'
      texter << (@skurk.tillhall =~ /\A(under|bakom|tillsammans|i|på) / ? 'Skurken gömmer sig ' : 'Skurkens tillhåll är ') + @skurk.tillhall
      vakt = self.fyll(VAKTER.sample)
      texter << (@sort == :person ? "Där hålls #{@ord[:hon]} fången, och stället vaktas av #{vakt}" : "Där finns också nyckeln till att få #{@ord[:henne]} tillbaka, och stället vaktas av #{vakt}")
    end
    return self.stycke(texter)
  end
  
  def komplikation
    return nil if rand(100) >= CHANS_KOMPLIKATION
    egna = {:person => KRANGEL_PERSON}[@sort] || (@levande ? KRANGEL_MANGA : KRANGEL_SAKER)
    return self.stycke([PROBLEM.sample, self.fyll((egna + KRANGEL_ALLA).sample)])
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
  
  # Gör ett stycke av några texter
  def stycke(texter)
    return texter.map{|text| self.mening(text)}.join(' ')
  end
  
  # Något som skurken har blivit av med: 'min stulna värmeugn' eller 'mitt stulna ekolod'
  def min_stulna_sak
    sak = @scenario.sak.verktyg(false)
    ett = sak =~ /\Aett /
    @stulet = sak.sub(/\A(en|ett) /, '')
    @ord[:den] = ett ? 'det' : 'den'
    return "#{ett ? 'mitt' : 'min'} stulna #{@stulet}"
  end
  
  # Luckorna som bara finns här. Stor bokstav i luckan ger stor bokstav i texten: %{Hon}
  def detalj(lucka)
    return Tabell.stor(self.detalj(lucka.to_s.sub(/\A./){|c| c.downcase}.to_sym)) if lucka =~ /\A[[:upper:]]/
    return @ord[lucka] if @ord[lucka].present?
    case lucka
    when :antal                then return (rand(99) + 2)
    when :en_tjuv              then return self.namn_och_yrke(self.ny_tjuv("allt som #{@skurk.name} hade stulit"))
    when :flera_djur_eller_ett then return @sort == :person ? super(:djur) : super(:flera_djur)
    when :raketattribut        then return @scenario.rymdraket.attribut
    when :syssla               then return self.fyll(SYSSLOR.sample)
    when :tid_sedan            then return TID_SEDAN.sample
    when :var                  then return @scenario.plats.var
    end
    return self.min_stulna_sak if lucka == :min_stulna_sak
    return super(lucka)
  end
end
