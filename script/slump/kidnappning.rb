# Kidnappning som huvuduppgift, berättad som en liten historia. Offret kommer från tabell 1 i offer.rb
#
# Historien har fem delar: upptakten, hur det gick till, kravet, ledtråden och ibland en komplikation
#
# I texterna går det att använda alla luckor i Tabell#detalj och Berattelse#detalj och dessutom de här, som handlar om just den här kidnappningen:
#   %{offer}                     Offrets namn, eller stadens eller planetens namn
#   %{vad}                       Det som är borta, till exempel 'allt vatten'
#   %{hon} %{henne} %{hennes}    Böjs efter offret: hon, han, den, det eller de
class Kidnappning < Berattelse
  # De sorters offer som består av människor eller andra varelser som kan tänka själva
  LEVANDE = [:person, :invanare, :befolkning, :foraldrar]
  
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
    :befolkning => ['En handelsraket landade på planeten %{offer} och möttes av total tystnad. Hela befolkningen, som befinner sig på %{niva}, är borta',
                    'Planeten %{offer} svarar inte på anrop. Husen står tomma, bara %{flera_djur} rör sig mellan dem. Befolkningen, som befinner sig på %{niva}, blev bortförd %{tid_sedan}',
                    'Det sista som hördes från planeten %{offer} var %{musik} på alla radiofrekvenser. Sedan blev det tyst. Någon har tagit hela befolkningen, som befinner sig på %{niva}'],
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
  
  ANNARS_LEVANDE = ['förvandlas %{hon} till %{flera_djur_eller_ett}','skickas %{hon} till %{tid}, enkel resa','får %{hon} lyssna på %{musik} i all evighet',
                    'säljs %{hon} till en cirkus','matas %{flera_djur} med %{henne}']
  
  ANNARS_SAKER = ['sprängs alltihop','skickas alltihop till %{tid}, enkel resa','sänks alltihop i %{vatska}','säljs alltihop som souvenirer']
  
  # Det som ligger kvar på platsen och visar vägen
  LEDTRADER = ['På platsen ligger %{sak} med en etikett från affären närmast skurkens tillhåll','På marken finns fläckar av %{vatska}, och de leder åt rätt håll',
               'En av hejdukarna har tappat en dagbok, full av klagomål på maten i tillhållet','I en papperskorg ligger en karta där någon har skrivit "HIT SKALL VI INTE" med stora bokstäver',
               'Spår av %{material} visar vilken väg de tog','Ett halvt vykort med texten "Hälsningar från skurken" har fastnat i en buske',
               'Någon har glömt ett kvitto på rep, säckar och %{sak}, med leveransadress','%{Djur} på platsen såg allt och kan peka ut riktningen, om den får mat',
               'En räknesticka med %{skurks} initialer ligger kvar. Den är inställd på avståndet till tillhållet']
  
  # Det som gör det hela krångligare
  KRANGEL_PERSON = ['Skurken har tagit fel person. Det var egentligen %{nagon} som skulle ha försvunnit','%{Hon} har börjat trivas och vill inte bli räddad',
                    '%{Hon} har planerat alltihop själv','Den som sitter fången är en förklädd android. Var den riktiga är vet ingen',
                    '%{Hon} har redan rymt, men gått vilse %{var}',
                    '%{Hon} har blivit förälskad i en av vakterna','%{Hon} har tagit över ledningen för hela ligan',
                    '%{Hon} har tappat minnet och tror att %{hon} är %{nagon}','%{Hon} vägrar att lämna tillhållet utan %{djur}',
                    '%{Hon} har blivit krympt och förvaras i en tändsticksask','Skurken har redan släppt %{henne}, men %{hon} har inte märkt det',
                    '%{Hon} har en tvilling, %{personen}, som också har försvunnit',
                    '%{Hon} klagar så mycket på maten att skurken gärna betalar för att bli av med %{henne}',
                    '%{Hon} har bytt plats med %{nagon}, som spelar med för att få mat']
  
  KRANGEL_MANGA = ['Ungefär hälften har börjat trivas och vill inte bli räddade','En av de bortförda är skurkens spion','De bortförda har valt en egen ledare, som är värre än skurken',
                   'En enda blev kvar, %{nagon}, och ingen tror på vad den berättar',
                   'De bortförda har startat en egen stad och vill ha självständighet','De bortförda har blivit hypnotiserade och tror att de är %{flera_djur}',
                   'En av de bortförda, %{personen}, har lyckats rymma, men minns allt baklänges','Skurken har tappat räkningen, och %{antal} av dem är borta på riktigt',
                   'De bortförda tror att de är på semester och har klagat på utsikten',
                   'Några som aldrig blev bortförda påstår att de blev det, för att få vara med i tidningen',
                   'De bortförda har delat upp sig i två lag som spelar %{idrott} och vill inte avbryta matchen']
  
  KRANGEL_SAKER = ['Det som gruppen hittar först är en förfalskning av %{material}','%{En_tjuv} har redan stulit alltihop från skurken','Ägarna har hunnit få ut på försäkringen och vill helst inte ha tillbaka något',
                   'Alltihop är på väg att växa ihop och går snart inte att dela på','%{Personen} har köpt alltihop i god tro och har kvitto',
                   'Alltihop har blivit radioaktivt och sänder ut %{stralar}','Skurken har gömt alltihop så väl att inte ens skurken hittar det',
                   'Alltihop är utspritt på %{antal} olika platser','Det fanns en bomb gömd bland det som stals, och ingen har berättat det för skurken',
                   '%{Flera_djur} har byggt bo i alltihop och är fridlysta']
  
  KRANGEL_ALLA = ['Kidnappningen var bara en avledande manöver. Under tiden försvann %{sak} från ett museum',
                  'Det är inte den första kidnappningen. Det har hänt varje år på samma dag, och ingen har vågat säga något',
                  'Lösensumman är redan betald, men av misstag till %{personen}','Kidnappningen är beställd av %{personen}, som låtsas vara förtvivlad',
                  'En annan skurk, %{andra_skurken}, påstår sig ha gjort det och kräver äran']
  
  # Kort, för sidohändelser
  def slumpa
    return @scenario.offer.kidnappning
  end
  
  # Hela historien som en lista med stycken
  def berattelse
    text, singular, @sort, objekt = @scenario.offer.offer
    self.ny_berattelse(@scenario.skurk.slumpa)
    @levande = LEVANDE.include?(@sort)
    self.satt_ord(text, objekt)
    annars = @levande ? ANNARS_LEVANDE : ANNARS_SAKER
    egna   = {:person => KRANGEL_PERSON}[@sort] || (@levande ? KRANGEL_MANGA : KRANGEL_SAKER)
    stycken = self.historia([self.upptakt(objekt), self.hur_det_gick_till, self.kravet(annars), self.sparen, self.komplikation(egna + KRANGEL_ALLA), self.tjuven])
    return stycken + @scenario.vittne.slumpa(:kidnappning, @skurk)
  end
  
  # Orden som hör till just den här kidnappningen
  def satt_ord(text, objekt)
    @ord[:offer] = objekt.respond_to?(:name) ? objekt.name : objekt
    @ord[:vad]   = text[/\A(Allt.*?) på planeten/, 1].to_s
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
    texter = [UPPTAKTER[@sort].sample]
    texter << "#{Tabell.stor(objekt.han_hon)} är #{objekt.relation}" if @sort == :person && objekt.relation.present?
    return self.stycke(texter)
  end
  
  # Hur det gick till, vem som gjorde det och varför
  def hur_det_gick_till
    hur  = {:person => HUR_PERSON}[@sort] || (@levande ? HUR_MANGA : HUR_SAKER) + HUR_STORT
    vill = (@levande ? VILL_LEVANDE : VILL_SAKER) + VILL_ALLA
    return self.stycke([hur.sample, self.skurken, '%{Skurkhon} ' + vill.sample])
  end
  
  # Ledtråden och vart den leder
  def sparen
    tillhall, vakt = self.tillhallet
    dar = @sort == :person ? 'Där hålls %{hon} fången' : 'Där finns också nyckeln till att få %{henne} tillbaka' if tillhall
    return self.stycke([LEDTRADER.sample, tillhall, dar, vakt])
  end
  
  # Luckan som bara finns här
  def detalj(lucka)
    return super(@sort == :person ? :djur : :flera_djur) if lucka == :flera_djur_eller_ett
    return super(lucka)
  end
end
