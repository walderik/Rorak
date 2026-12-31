# Också känt som ' + 'Aliens'
# Tabell 20 - BeM
class Bem
  attr_accessor :description, :name, :attributes, :planet, :fortplantning, :no_skills
  
  ANIMAL_INTELLIGENS = %w(intelligenta människolika civilisationsskapande superintelligenta telepatiska kloka begåvade logiska aggressiva djuriska boklärda visa humana smarta 
                          empatiska lättirriterade visa grälsjuka gatusmarta instinktiva)
  HORRORS = ['fasansfulla','hemska','iskalla','fruktansvärda','skrämmande','skräckingjagande','skoningslösa','osårbara','ostoppbara','obevekliga','outtröttliga','kusliga']
  
  ALIENS_COLORS = %w(gröna gröna blå grå grå rosa röda blodröda halvgenomskinliga guldfärgade silverfärgade skinande vibrerande regnbågsfärgade)
  
  BESKRIVNINGAR = ['BEM','Bug Eyed Monsters','Aliens','Rymdvarelser','Utomjordingar','Utomjordingar','Varelser från yttre rymden','Humanoider','Humanoid-liknande']
  STORA_PREFIX = %w(Diplicus Giganticus Härskar Mega Superior Super Kejsar Döds Mörker Dark Biggus Riesenisk Regeln Vorgesetzter Dödsmörker Imperator Todesfinsternis Tod Dunkelheit
                    Ténèbres Swartze Règles Mort Grand Gros)
  MASKINSTORLEKAR = ['','','','','','supergigantiska ','gigantiska ','stora ','små ','mikroskopiska ']
  MASKINER = ['%{robot}robotar','maskiner','mördarmaskiner','utrotningsmaskiner','dödsautomater','elektronhjärnor','bärsärkarmaskiner','avrättningsmaskiner']
  MASKINSTRALAR = ['jordbävnings','döds','värme','kyl','pest','maser','X-','lasso','livsenergi','radioaktivitets','svaghets','förvirrings','galenskaps','förstorings','förminsknings',
                   'laser','explosions','aggressivitetsskapande ']
  MOLNSTORLEKAR = ['','','supergigantiska ','gigantiska ','stora ','små ','galaxomspännande ']
  SKOGSPREFIX = %w(Sjumila Mörka Djupa Dark Gröna Grönare Schumila Grün Vert Greener Healthy Bladdernut Wretched Stormiga Stormy Whimsical Impulsiva Skräckens Horror Fuktiga Moist)
  SKOGSNAMN = %w(Woodland Wood Skog Djungel Thicket Timberland Wilds Timmermark Vildmark Mark Grove Woods Libres Royale Wald Brume Brillante Dschungel Wildnis stürmisch Manjana)
  PLANETTACKARE = ['växtlighet','skog','tänkande jordlager','mossa','lavar','mycel','nätverk av kanaler','nätverk av skogsdungar','korallrev','slem','regnskog']
  HUMANOIDSTORLEKAR = %w(små små stora långa smala tunga pyttesmå tjocka)
  HUMANOIDNAMN = %w(blippblipp kling blipp bip bing blong blopp glipp poing ping bling poing biong pling plirr blirr bzzt zapp papp plopp plipp blipp)
  SLEMEGENSKAPER = ['hotfulla','kramande','telepatiska','aggressiva','%{farg}','kletiga','kriminella','gängbildande','svärmande','hyperintelligenta','missbrukande','svällande','slippriga']
  SLEMDJUR = %w(amöbor amöbor iglar sniglar urslem slemsvampar sjögurkor blobbar globbar)
  SLEMNAMN = ['blob','glob','blub','glub','blobobob','globobob','glolobob','puff','bluff','flupp','pluff','gloff','lobb','blobb','glubbibubb']
  SNALLA_EGENSKAPER = ['snälla','välmenande','fantastiska','normbrytande','omtänksamma','frestande','givmilda','omtänksamma','hjälpsamma','roliga','spexiga','flitiga och produktiva']
  FABRIKSEGENSKAPER = ['',' med raketer',' som flyter',' som drivs av kol',' som slukar uran',' som bara vill väl',' som drivs av %{vatska}']
  ENERGIER = %w(energi energi ljus ljusfälts elektricitet magnetism radioaktivitets röntgen värme köld elektromagnetism gravitations känsloenergi)
  VAXTER = ['träd','växter','svampar','blommor','köttätande växter','lianer','orkideer','ekar','gigantiska träd','giftig murgröna']
  KOLLEKTIVPREFIX = %w(Kollektivet kollektiva Gemensamma Assimilationen Konfederationen Gemenskapen Gruppen Mängden Alla Stora Bara Förenade United Join Annex Consort
                       Harmoniska Harmony Allierade Fredliga Kombinerade Vereinigt Zusammen Uni Unionen Unis Enkla Basic Pacifique Friedlich)
  ASSIMILERADE = ['Helt','De flesta individer är','Alla produktiva individer är','Fullständigt','Några är','Alla kvinnor är','Alla män är','Alla vetenskapsmän är','Alla barn är',
                  'Alla militärer är','Alla forskare är']
  INTELLIGENSGRADER = ['mycket ','ganska ','väldigt ','otroligt ','lite ','','','','','','','']
  TALSATT = ['','','','','','','','','fnittrande ','pipigt ','mullrande ','snabbt ','långsamt ','skorrande ','stelt ','surrande ','hest ','viskande ','skrikande ','tutande ']
  KOMMUNIKATIONSSATT = ['lukter','ljussignaler','gester','hopprörelser','antydningar','feromoner','skrivtecken','dryckesritualer','mutationer','beröringar','kroppsrörelser','gåvor','elektriska stötar',
                        'danssteg','beröringar','matematiska uttryck','logiska konstruktioner','ansiktsuttryck','egna teckenspråk','radiovågor','radioaktiva signaler','lerkast','strider',
                        'doftmarkeringar','dikter','ristade symboler','färgskiftningar','visslingar']
  LIKNANDE_VARELSER = ['dimensionsskiftare','elektricitetsvarelser','skapare','kollektiv intelligens','rymdhålsantikroppar','kattliknande varelser','drakliknande varelser',
                       'grodliknande varelser','hundliknande varelser','människolika','växtvarelser','musselliknande, ev med ben','nästan humanoida','dinosaurievarelser',
                       'balongliknande varelser']
  UTSONDRINGSSATT = %w(Dreglar Slemmar Spottar Utsöndrar Svettas Gråter Dricker Kräks)
  GENIOMRADEN = ['politik','%{musik}','handel','logistik','retorik','kurragömma','sprängämnen','terror','vapen']
  FODA = ['rost','radioaktivitet','insekter','växter','kött','olja','arsenik','%{material}', 'böcker','kläder','rått kött','allt möjligt','levande föda',
          'gräs','maskar','ostron','saker med stark lukt','gammalt kött','solstrålar','fett','%{vatska}','ost','ljud','skräck']
  PARASITPLATSER = ['%{djur}','träd','människor','andra av sin sort','%{djur2}','stora havsdjur','stora däggdjur',
                    'rymdhål','vattenvarelser','natten','drömmar']
  STRESSREAKTIONER = ['Svimmar','Flyr','Kräks','Anfaller vilt','Skriker','Gömmer sig','Anfaller blint','Springer iväg']
  GILLAR_OCH_OGILLAR = ['mörker','skönhet','järnvägar','rymden','barn','skog','stress','att gräva','jakt','strid','äventyr','pengar','fred','%{djur}','%{material}',
                        '%{idrott}','%{land}','att planera','att stå i kö','rättvisa','att bada bastu']
  EGENSKAPER = ['Metallvarelser','Tentakelförsedda','Vårtiga','Bubblande','Vingförsedda','Huvudlösa','Ormboliknande','Platta','Gröna','%{farg}','Rakbladsförsedda',
                'Många tänder','Klor','Håriga','Pratglada','Ulliga','Ögon på skaft','Hovar','Smala lemmar','Skelettansikten','Skrynkliga','Prickiga','Syrautsöndrande',
                'Gummiliknande','Vitmenade','Illaluktande','Gillar handel','Gillar gömma saker för bättre tider','Pung på magen','Gasuppbyggda','Hundratals ben',
                'Upprättstående','Juridiska genier','Affärsmässiga','Saknar känslor','Amorfa','Smidiga','Graciösa','Kameleonter','Formförändrare','Hjulförsedda','Fyrkantiga',
                'Trädliknande','Vill bli Galactic Overlords','Kubiska','Har sugkoppar','Benrangel','Saknar skelett','Har exoskelett','Zeppelinarliknande','Kräks ofta',
                'Hypnotiserande','Halvgenomskinliga','Har propeller','Ormlika','Fjälliga','Snabbrörliga','Betar','Giftiga','Radioaktiva','Fruktansvärt starka','Nomader',
                'Väldigt svaga','Orkar inte gå själva','Sexgalna','Kalla','Har kroppstemperatur under fryspunkten','Har kroppstemperatur över 100 grader','Eldsprutande',
                'Lättare än luft','Radarsinne','Röntgenblick','Svampartade','Piprökande','Stenliknande','Roterande','Superhörsel','Hungriga','Matfixerade','Har raketer',
                'Konstintresserade','Spinner nät','Vansinniga','Blodsugare','Spelgalna','Filosofiskt lagda','Depressivt lagda','Mångfacetterade ögon','Humorlösa','Lättantända',
                'Byråkrater','Självlysande','Antenner','Snabbförökande','Kan bli flytande','Skör kropp','Elektriska','Glasliknande kropp','Mjuk kropp','Kannibaler',
                'Skägg','Långt hår','Vill göra allt med långa ceremonier','Förstår inte konceptet "egendom"','Anser ära väldigt viktigt','Ser ära i bra stölder','Lekfulla',
                'Ser ära i att lura andra','Kan öppna maskål','Kan förlänga sina lemmar','Har snabel','Flockvarelser','Ärver minnet från sina föräldrar',
                'Har ett kollektivt minne','Alla honor har dött ut','Alla hanar har dött ut','Kan inte längre få barn','Saknar begreppet "jag"','Kan leva i vakuum',
                'Totala individualister','Kan jungfrufödas','Slemmiga','Behöver inte vaccineras','Orsakar allergi hos de flesta','Flintskalliga','Tycker inte om att vara stilla',
                'Kan lyssna på radiovågor','Vill vara vänner','Nattaktiva','Pung på ryggen','Är så bra på matte att de inte behöver räknestickor','Lever i århundraden',
                'Blir bara ett par år gamla','Tycker inte om att säga ja till saker','Äventyrliga','Dreglar när de äter','Pacifister','Teologer','Revirägande',
                'Behöver dykardräkt i normal atmosfär','Kan aldrig byta åsikt','Behöver vara fuktiga','Drar gärna ordvitsar','Blir lätt distraherade','Psykopater','Schizofrena',
                'Behöver ingen sömn','Tål nästan alla gifter','Asätare','Jagar med fällor','Krigiska','Har svårt att lita på andra','Uppfinningsrika','Har stora ögon',
                'Har simhud mellan fingrar och tår','Har stora, slaka öron','Öronen är spetsiga','Består mest av fett','Dör om deras partner dör','Kapitalister','Vallar skog',
                'Speciellt minne: Oviktigt glöms direkt och viktigt glöms aldrig','Snåla','Generösa']
  FORTPLANTNINGSSATT = ['','','','','','','','','','Äggläggande, ','Äggläggande, ','Befruktar andras ägg, ','Med sporer, ','Med pollen, ']
  FORE_DODEN = ['','','','','','','','','Skriker sorgset och ', 'Springer runt brinnande och ','Dör långsamt och sedan ','Gör en kraftfull attack mot närmaste fiende och ',
                'Utsöndrar mängder av %{vatska} och sedan ','Skickar ut ett varningsrop och ']
  NO_SKILLS = ['Bränna','Dela sig','Pansar','Explodera','Flyga','Radiovågor','Regenerera','Rymdtidsvävshoppa','Krossa','Röntgensyn','Kärnreaktion','Svälla','Tända eld',
               'Krympa','Mala','Titta långt','Titta nära','Målsöka','Värme','Kyla','Osynlighet','Äta fiender','Slemma','Bli vätska','Ostoppbar','Telepati','Studsa',
               'Ignorera gravitationen','Skjuta projektiler']
  CHANS_ROBOT_OFARDIGHET = 25 # Procents chans att en slumpad ofärdighet är en som robotar eller androider brukar ha
  OVANLIGA_NO_SKILLS = ['Osårbar','Ge energi','Regenerera','Gudsemulering (%{gud})','Räkna svåra tal','Mångdimensionalogi','Visa rörliga bilder','Katalysera','Förtunna sig',
                        'Månggenerationsminne','Spå framtiden','Klona sig','Bygga kopior av sig själv','Skapa liv','Byta kropp med %{djur}']
  
  def initialize(scenario, is_befolkning, set_fortplantning=false)
    @scenario = scenario
    @is_befolkning = is_befolkning
    @attributes = Array.new
    @attributes_with_my_name = Array.new
    @no_skills = Array.new
    special_rnd = rand 100
    @description, name_suggestions = special_bem(special_rnd, is_befolkning) # Returnerar nil, nil om inget är specialare
    @name ||= RandomName.bem(name_suggestions)
    if @description.nil?
      @siz           = self.storlek.capitalize
      @int           = self.intelligens
      @kommunikation = self.get_kommunikation if rand(100) < 50
      @env           = self.get_livsmiljo     if rand(100) < 60 || !is_befolkning
      self.set_estetik
      @description   = self.special_attribute(is_befolkning)
      @description ||= BESKRIVNINGAR.sample
    end
    @fortplantning   = self.get_fortplantning if set_fortplantning
    @dod             = self.death
    @forflyttning    = self.movement
    if special_rnd > 5 # Se till att sådant som "Gigantiska dammoln" inte får attributes. Det blir för konstigt.
      # Vi borde ha någon form av attributes där man kan lägga till saker utefrån, Bland annat finns val att rasen har speciell magi
      num_attributes = rand(4) + rand(2) + 1
      while @attributes.length < num_attributes
        nytt_attribute = get_attribute
        @attributes << nytt_attribute
        @no_skills << nytt_attribute.gsub(/^Kan /,'') if nytt_attribute =~ /\AKan (?!inte |aldrig )/
      end
    end
    self.set_no_skills
  end
  
  def to_a
    @fortplantning ||= self.get_fortplantning
    trivs   = @env if @env.present?
    trivs ||= "#{@planet.planettyp} (#{@planet.name})" if @planet.present?
    trivs ||= 'Under jordliknande förhållanden'
    vanligen = (rand(100) < 30) ? Bem.livsaskadning(@scenario, false, false) : Bem.livsaskadning(@scenario, false, true) # Konstig kod för minska antalet 'Onda'
    out = Utskrift.namn(@name)
    out.concat Utskrift.falt('Beskrivning',   @description)
    out.concat Utskrift.falt('Storlek',       @siz)
    out.concat Utskrift.falt('Förflyttning',  @forflyttning)
    out.concat Utskrift.falt('Intelligens',   @int || 'Normal')
    out.concat Utskrift.falt('Kommunikation', @kommunikation || 'Normalt')
    out.concat Utskrift.falt('Trivs bäst',    trivs)
    out.concat Utskrift.falt('Är vanligen',   vanligen)
    out.concat Utskrift.falt('Fortplantning', @fortplantning)
    out.concat Utskrift.falt('Dödssätt',      @dod)
    out.concat Utskrift.lista('Information',  @attributes.uniq)
    out.concat Utskrift.lista('Ofärdigheter', @no_skills)
    return out
  end
  
  def to_s
    return self.to_a.join("\n")
  end  
  
  def is_befolkning?
    return @is_befolkning
  end
  
  #  Tabell 20 - BeM
  #  Slå först på den här tabellen för att se om det är ett specialmonster.
  #  Om det inte blir det, fortsätt då med tabell 20.1 - 20.11
  #  i nummerordning, utan att hoppa över någon av tabellerna
  def special_bem(rnd, is_befolkning)
    # Andra kan vara 'blobbar','hyperintelligent ljus'
    rnd += 5 unless is_befolkning
#    return nil, nil if rnd < 33
    storprefixes = STORA_PREFIX.dup
    color = ALIENS_COLORS.sample
    horror_how = HORRORS.sample
    animal_how = ANIMAL_INTELLIGENS.sample
    animal_how = ['mycket ','ganska ','väldigt '].sample + animal_how if rand(100) < 30
    if rnd < 2
      djur = @scenario.djur.urtidsdjur(false)
      storprefixes << RandomName.last
      name_suggestions = [djur, "#{djur}ius"].concat(storprefixes.collect{|p| "#{p} #{djur}"})
      name_suggestions.concat storprefixes.collect{|p| "#{djur} #{p}"}
      name_suggestions = name_suggestions.map{ |s| s.capitalize }
      @int = self.intelligens
      @no_skills << 'Krossa'                 if rand(100) < 20
      @no_skills << 'Äta fiender'
      @no_skills << 'Osårbar'                if rand(100) < 20
      @no_skills << 'Pansar'                 if rand(100) < 20
      return "Jättelika planetätande #{djur}", name_suggestions
    elsif rnd < 4
      size = MASKINSTORLEKAR.sample
      what = Tabell.fyll(MASKINER, :robot => Person::ROBOTAR.sample).sample
      name_suggestions = storprefixes.collect{|p| "#{p} #{horror_how} #{what}"}
      @int = self.intelligens
      @no_skills << 'Äta fiender'            if rand(100) < 30
      @no_skills << 'Osårbar'                if rand(100) < 50
      @no_skills << 'Målsöka'                if rand(100) < 40
      @no_skills << 'Pansar'                 if rand(100) < 40
      ray = MASKINSTRALAR.sample
      @no_skills << "Skjuta #{ray}strålar"
      return "#{size}#{horror_how} #{what} som önskar utplåna allt levande".capitalize, name_suggestions
    elsif rnd < 5
      size = MOLNSTORLEKAR.sample
      what = "interstellära "+['svarta',ALIENS_COLORS.sample].sample + [" dammoln",' gasmoln',' moln av partiklar'].sample
      name_suggestions = nil
      @int = self.intelligens
      @no_skills << 'Dela sig'
      @no_skills << 'Osårbar'                if rand(100) < 20
      @no_skills << 'Osynlighet'             if rand(100) < 30
      @no_skills << 'Krympa/Svälla'          if rand(100) < 70
      @no_skills << 'Tunna ut sig'           if rand(100) < 30
      @no_skills << 'Explodera'              if rand(100) < 30
      return "#{size}#{what}".capitalize, name_suggestions
    elsif rnd < 7
      storprefixes.concat SKOGSPREFIX
      skogar = SKOGSNAMN
      name_suggestions = Array.new
      storprefixes.each do |p|
        name_suggestions.concat skogar.collect{ |s| "#{p} #{s}"}
      end
      @int = self.intelligens
      @no_skills << 'Dela sig'               if rand(100) < 80
      @no_skills << 'Äta fiender'            if rand(100) < 50
      @no_skills << 'Månggenerationsminne'   if rand(100) < 10
      @no_skills << 'Skjuta projektiler'     if rand(100) < 20
      what = PLANETTACKARE.sample
      return 'Kollektiv planettäckande '+what, name_suggestions
    elsif rnd < 11
      @int = self.intelligens
      @kommunikation = self.get_kommunikation if rand(100) < 10
      self.set_estetik
      how  = HUMANOIDSTORLEKAR.sample
      @siz = ['','','','ganska ','väldigt ','mycket '].sample + how
      @no_skills << 'Osynlighet'             if rand(100) < 30
      @no_skills << 'Telepati'               if rand(100) < 50
      @no_skills << @scenario.psi.slumpa + ' (PSI)'
      return "#{how} #{color} #{%w(män män humanoider humanoider kvinnor).sample}", HUMANOIDNAMN
    elsif rnd < 14
      how = %w(jättelika enorma gigantiska stora människostora).sample
      atr = Tabell.fyll(SLEMEGENSKAPER, :farg => color).sample
      atr = 'mycket ' + atr if rand(100) < 30
      @int = self.intelligens
      @siz = ['','','','ganska ','väldigt ','mycket '].sample + how
      @kommunikation = self.get_kommunikation if rand(100) < 35
      slem = SLEMDJUR.sample
      @no_skills << 'Regenerera'             if rand(100) < 50
      @no_skills << 'Slemma' 
      @no_skills << 'Äta fiender'            if rand(100) < 30
      @no_skills << 'Skjuta projektiler'     if rand(100) < 30
      return "#{how} #{atr} #{slem}", SLEMNAMN
    elsif rnd < 16
      horrors = HORRORS + SNALLA_EGENSKAPER
      atr = Tabell.fyll(FABRIKSEGENSKAPER, :vatska => @scenario.rymdraket.material_floating).sample
      @int = self.intelligens
      self.set_estetik
      @siz = ['Stora','Jättestora','Fotbollsplansstora','Stor som en stad','Stora som hus'].sample
      @no_skills << 'Bygga kopior av sig själv'
      @no_skills << 'Skjuta projektiler'     if rand(100) < 90
      @no_skills << 'Mångdimensionalogi'     if rand(100) < 20
      @no_skills << 'Osårbar'                if rand(100) < 30
      @no_skills << 'Ostoppbar'              if rand(100) < 40
      @no_skills << 'Räkna svåra tal'        if rand(100) < 30
      @no_skills << 'Pansar'                 if rand(100) < 20
      @no_skills << 'Regenerera'             if rand(100) < 60
      @no_skills << 'Ge energi'              if rand(100) < 40
      return "Levande #{horrors.sample} fabrikskomplex#{atr}", nil
    elsif rnd < 19
      @no_skills << 'Flyga'
      @no_skills << 'Ignorera gravitationen' if rand(100) < 90
      @no_skills << 'Skjuta projektiler'     if rand(100) < 90
      @no_skills << 'Mångdimensionalogi'     if rand(100) < 20
      @no_skills << 'Pansar'                 if rand(100) < 20
      return "Levande rymdraketer (till exempel #{@scenario.rymdraket.slumpa})", nil
    elsif rnd < 21
      @int = self.intelligens
      self.set_estetik
      @no_skills << 'Skapa liv'
      @no_skills << 'Ignorera gravitationen' if rand(100) < 30
      @no_skills << 'Bygga kopior av sig själv' if rand(100) < 30
      @no_skills << 'Osårbar'                if rand(100) < 30
      @no_skills << 'Regenerera'             if rand(100) < 30
      @no_skills << 'Ge energi'              if rand(100) < 20
      @no_skills << 'Gudsemulering'          if rand(100) < 20
      return "Genetisk fabrik som bygger massor av #{@scenario.random_ras(self.name).name}", storprefixes if is_befolkning
      return "Genetisk fabrik som svävar runt i rymden och bygger massor av #{@scenario.random_ras(self.name).name}", storprefixes
    elsif rnd < 25
      energi = ENERGIER.sample
      @int = self.intelligens
      @kommunikation = self.get_kommunikation if rand(100) < 15
      self.set_estetik
      @siz = ['','','','ganska ','väldigt ','mycket '].sample + self.storlek
      ren_energi = energi.sub(/(fält|aktivitet|gravitation)s\z/){ $1 } # Utan s, 'ljusfälts' passar bara i 'ljusfälts-varelser'
      @no_skills << 'Ge ' + ren_energi
      @no_skills << 'Neutralisera '+ren_energi   if rand(100) < 40
      @no_skills << 'Regenerera'             if rand(100) < 30
      return "#{color.capitalize} #{energi}-varelser"
    elsif rnd < 27
      @no_skills << 'Resa i tiden'
      @no_skills << 'Regenerera'             if rand(100) < 30
      @int = self.intelligens(animal_how)
      riktning = ['runt i','genom','framåt i','hit genom','hit genom','uppåt i'].sample
      return "#{animal_how} #{@scenario.djur.slumpa(false)} som färdats #{riktning} tiden från en tid på #{@scenario.plats.niva}", nil
    elsif rnd < 29
      @int = self.intelligens(animal_how)
      liknande = ['','','','-liknande'].sample
      return "#{animal_how} #{@scenario.djur.slumpa(false)}#{liknande}", nil
    elsif rnd < 30
      @int = self.intelligens(animal_how)
      liknande = ['','','','-liknande'].sample
      @no_skills << 'Studsa'                 if rand(100) < 20
      return "#{animal_how} #{@scenario.djur.mamalian(true)}#{liknande}-människor", nil
    elsif rnd < 32
      riktning = ['runt i','genom','framåt i','hit genom','hit genom','uppåt i'].sample
      monster = Monster.overnat_varelse(:scenario => @scenario, :stubb => true)
      @int = 'Normal för sin sort'
      @no_skills << 'Resa i tiden'           if rand(100) < 30
      @no_skills << 'Äta fiender'
      @no_skills << 'Osårbar'                if rand(100) < 90
      @no_skills << @scenario.magi.slumpa(true)  if rand(100) < 70
      return "Övernaturliga varelser (#{monster.typ_text}) som färdats #{riktning} tiden från en tid på #{@scenario.plats.niva}"
    elsif rnd < 33
      thing = VAXTER.sample
      @int = self.intelligens(animal_how)
      @kommunikation = self.get_kommunikation if rand(100) < 20
      self.set_estetik
      @no_skills << 'Telepati'
      @no_skills << 'Regenerera'             if rand(100) < 50
      @no_skills << 'Månggenerationsminne'   if rand(100) < 70
      @no_skills << @scenario.magi.slumpa(true)  if rand(100) < 40
      return "#{animal_how} #{thing}", nil
    elsif rnd < 34
      # Här måse vi sätta namnet direkt.
      prefixes = KOLLEKTIVPREFIX+storprefixes
      self.name = RandomName.bem(prefixes)
      ut = "Kollektiv av assimilerade raser. Däribland "
      raser = Array.new
  #    2.times do 
      (rand(4)+1).times do 
        ras = @scenario.random_ras(self.name, is_befolkning)
        ras = @scenario.ny_ras(is_befolkning, false) if raser.include? ras
        asim = ASSIMILERADE.sample
        ras.attributes << "#{asim} assimilerade av #{self.name}"
        raser << ras
      end
      ut << raser.collect{ |ras| ras.name }.join(' och ')+'.'
      @int = self.intelligens(animal_how)
      @kommunikation = self.get_kommunikation if rand(100) < 20
      @no_skills << 'Telepati'               if rand(100) < 80
      @no_skills << 'Månggenerationsminne'
      @no_skills << 'Byta kropp'             if rand(100) < 50
      return ut
    end
    return nil, nil
  end
  
  
  def set_estetik
    estetik = Bem.estetik(@scenario)
    @attributes << estetik if estetik.downcase != 'normala'
  end
  
  # Tabell 20.1 - Storlek
  def storlek
    rnd = rand 110
    if rnd < 3
      @no_skills << 'Osårbar'
      @no_skills << 'Förtunna sig'          if rand(100) < 20
      return 'odefinierbar storlek'
    end
    if rnd < 9
      @no_skills << 'Svälla'                 if rand(100) < 50
      @no_skills << 'Krympa'                 if rand(100) < 50
      return 'växlande storlek'
    end
    if rnd < 11
      @no_skills << 'Dela sig'               if rand(100) < 50
      return 'mikroskopiskt små'
    end
    return 'förstoringsglas behövs' if rnd < 13
    return 'tummstora'              if rnd < 18
    return 'pyttesmå'               if rnd < 25
    return 'mindre än människor'    if rnd < 35
    return 'människostora'          if rnd < 50
    return 'medelstora'             if rnd < 60
    return 'större än människor'    if rnd < 67
    if rnd < 70
      @no_skills << 'Svälla'                 if rand(100) < 30
      return 'tjocka'
    end
    if rnd >= 76 && rnd < 98
      @no_skills << 'Krossa'
      @no_skills << 'Ostoppbar'              if rand(100) < 70
      @no_skills << 'Ignorera gravitationen' if rand(100) < 30
    end
    return 'jättestora'             if rnd < 75
    return 'stora som hus'          if rnd < 78
    return 'fotbollsplansstora'     if rnd < 82
    return 'jättelika'              if rnd < 86
    return 'stora som en stad'      if rnd < 91
    return 'gigantiska'             if rnd < 95
    return 'större än gigantiska'   if rnd < 98
    if rnd < 100
      @no_skills << 'Osårbar'                if rand(100) < 70
      @no_skills << 'Osynlighet'             if rand(100) < 50
      @no_skills << 'Förtunna sig'          if rand(100) < 30
      return 'ej av fast materia'
    end
    return 'människostora'
  end
  
  # Tabell 20.2 - Intelligens
  def intelligens(animal_how = nil)
    rnd = rand 100
    how = INTELLIGENSGRADER.sample
    return "#{how}instinktiva"               if rnd < 6
    return "#{how}dumma"                     if rnd < 16
    if rnd < 25
      if animal_how.nil?
        animal_how = ANIMAL_INTELLIGENS.sample
      end
      return how + how + animal_how if rand(100) < 25
      return how + animal_how
    end
    return 'kollektiv intelligens'           if rnd < 31
    return 'normalintelligenta'          if rnd < 40
    return 'mänsklig intelligens'            if rnd < 50
    return 'anpassar sig efter omgivningen'  if rnd < 53
    return "#{how}smarta"                    if rnd < 70
    if rnd < 72
      return "blir smartare genom att #{['äta','dricka','konsumera','lösa upp och suga i sig','lura i sig','klösa i sig'].sample} andras " + 
             %w(intelligens hjärnor känslor ryggmärgsvätska tankar hjärtan).sample
    end
    if rnd >= 87 && rnd < 90
      @no_skills << 'Räkna svåra tal'
      @no_skills << 'Mångdimensionalogi'     if rand(100) < 5
    end
    return "vetenskapliga genier (#{@scenario.upptackt.vetenskapsman})" if rnd < 87
    return "otroliga genier"                 if rnd < 90
    if rnd < 95
      @no_skills << @scenario.magi.slumpa(true)  if rand(100) < 70
      @no_skills << 'Gudsemulering'          if rand(100) < 20
      @no_skills << 'Spå framtiden'          if rand(100) < 70
      return "övernaturliga genier"
    end
    return "deras intelligens går inte att definiera enligt våra mått."
  end
  
  # Tabell 20.4 - Kommunikation
  def get_kommunikation
    rnd = rand 60
    how = TALSATT.sample
    return "Talar #{how}som i " + @scenario.plats.land              if rnd < 3
    return "Talar #{how}en urgammal variant av det man talar i " + @scenario.plats.land if rnd < 5
    return "Talar #{how}språket i " + @scenario.plats.land          if rnd < 10
    return "Kommunicerar inte på något begripligt sätt"       if rnd < 18
    if rnd < 23
      via = "en #{how}blandning av språken från #{@scenario.plats.land} och #{@scenario.plats.land_el_planet}"
    elsif rnd < 25
      via = 'teckenspråk från ' + @scenario.plats.land_el_planet
    elsif rnd < 26
      via = "#{['utbyte av','viftande med','förflyttning av'].sample} #{@scenario.rymdraket.material_hard}"
    end
    via ||= KOMMUNIKATIONSSATT.sample
    
    enkelt = KOMMUNIKATIONSSATT.include?(via)
    via = 'mycket exakta ' + via                       if rand(100) < 10 && enkelt
    via = 'rytmiska ' + via                            if rand(100) < 10 && enkelt
    via += ' på vers'                                  if rand(100) < 10
    via += ' utan ' + ['verb','substantiv','pluralformer','första person','räkneord','räkneord högre än två'].sample if rand(100) < 10
    if via.include?('mutationer')
      @attributes << "Använder #{@scenario.mutation.slumpa} för kommunikation"
    end
    return "Kommunicerar via " + via
  end
  
  
  # Tabell 20.5 - Special attribut
  def special_attribute(is_befolkning)
    rnd = rand(90)+10
    return nil if rnd < 58
    return "#{%w(Avkomma Barn Avkomlingar Yngel).sample} av #{@scenario.overnaturligt.ond_gud}" if rnd < 61
    return "En himlakroppsvarelse - #{HimlaKropp.random(@scenario)}"               if !is_befolkning && rnd < 63
    return ALIENS_COLORS.sample + ' intelligenta nyanser'                          if rnd < 64
    description   = 'varelser som liknar ' + @scenario.djur.slumpa(false)      if rnd < 71
    description ||= "varelser av #{@scenario.rymdraket.material_hard}"                       if rnd < 73
    description ||= LIKNANDE_VARELSER.sample
            
    description = 'Kiselbaserade ' + description                                   if rand(100) < 5
    description = 'mångdimensionella ' + description                               if rand(100) < 5
    description = 'maskinella ' + description                                      if rand(100) < 5
    return description
  end
  
  # Tabell 20.6 Attribut
  def get_attribute
    max = 116
    if rand(max) < 1
      no_skill = "#{@scenario.mutation.mutationsperiod} #{@scenario.mutation.slumpa}"
      @no_skills << no_skill
      return "Kan #{no_skill}" 
    end
    return "Verktygsförsedda (#{@scenario.sak.verktyg(false)})" if rand(max) < 1
    return "Är ofta #{@scenario.soldater.slumpa}" if rand(max) < 1
    return "Kan regenerera"           if rand(max) < 1
    return "Kan regenerera #{@scenario.mutation.kroppsdel}"           if rand(max) < 1
    return "Består delvis av #{@scenario.rymdraket.material_hard}"      if rand(max) < 1
    return "#{['Bra på','Mästare på','Älskar','Gillar','Ogillar'].sample} #{@scenario.musik.slumpa}" if rand(max) < 1
    return "Kan #{@scenario.magi.slumpa(true)}"                   if rand(max) < 1
    return "Har #{rand(6)+rand(6)+2} armar"                   if rand(max) < 1 && self.attributes.none?{ |str| str.include?(' armar')}
    return "Har #{rand(6)+rand(6)+rand(6)} ben"               if rand(max) < 1 && self.attributes.none?{ |str| str.include?(' ben')}
    return "Har #{rand(5)+2} huvuden"                           if rand(max) < 1 && self.attributes.none?{ |str| str.include?(' huvud')}
    return "Har #{rand(6)+rand(6)+rand(100)} ögon"            if rand(max) < 1 && self.attributes.none?{ |str| str.include?(' ögon')}
    return "Har #{rand(3)+rand(3)+2} svansar"                 if rand(max) < 1 && self.attributes.none?{ |str| str.include?(' svansar')}
    return "#{Person::SAMLA.sample}samlare"                   if rand(max) < 1
    return "#{UTSONDRINGSSATT.sample} #{@scenario.rymdraket.material_floating}" if rand(max) < 4
    return "Uppbyggda av #{@scenario.rymdraket.material_floating}" if rand(max) < 1
    return "Kan spruta #{@scenario.rymdraket.material_floating}"        if rand(max) < 1
    return 'Genier på ' + Tabell.fyll(GENIOMRADEN, :musik => @scenario.musik.slumpa).sample if rand(max) < 1

    if rand(max) < 1
      askadning = Bem.livsaskadning(@scenario, false)
      return askadning + ' religiösa fanatiker som dyrkar ' + @scenario.overnaturligt.gudanamn if askadning.include? 'ond'
      return askadning + ' religiösa fanatiker'
    end
    if rand(max) < 1
      ras = @scenario.random_ras(self.name, false)
      ras.attributes  << "Har förslavat #{self.name}"
      self.attributes << "Slavar åt #{ras.name}"
    end
    if rand(max) < 4 && self.attributes.none?{ |str| str.include?('symbios')}
      ras = @scenario.random_ras(self.name, true)
      ras.attributes  << "Lever i symbios med #{self.name}"
      self.attributes << "Lever i symbios med #{ras.name}"
    end
    if rand(max) < 1 
      psis = Array.new
      (rand(4)+1).times do
        psis << @scenario.psi.slumpa
      end
      return 'Kan ' + psis.uniq.join(' och ') + ' (PSI)'
    end
    if rand(max) < 1
      mat   = @scenario.stralar.slumpa if rand(100) < 5
      mat ||= Tabell.fyll(FODA, :material => @scenario.rymdraket.material_hard, :vatska => @scenario.rymdraket.material_floating).sample 
      return ['Äter ','Äter ','Lever på ','Älskar att äta ','Blir illamående av ','Frossar på '].sample + mat
    end
    if rand(max) < 1 && self.attributes.none?{ |attr| attr.include?('parasit')}
      if rand(100) < 30
        ras = @scenario.random_ras(self.name, false)
        ras.attributes  << "Har #{self.name} som parasiter"
        return "Är parasiter till (lever av) #{ras.name}"
      else
        return 'Lever som parasit på ' + Tabell.fyll(PARASITPLATSER, :djur => @scenario.djur.slumpa(false), :djur2 => @scenario.djur.slumpa(false)).sample
      end
    end
    return STRESSREAKTIONER.sample + ' vid stress eller fara' if rand(max) < 1
    
    if rand(max) < 2
      return ['Älskar','Hatar','Tycker om','Ogillar'].sample + ' ' + 
             Tabell.fyll(GILLAR_OCH_OGILLAR,
            :djur => @scenario.djur.slumpa(false), :material => @scenario.rymdraket.material_hard, :idrott => @scenario.idrott.slumpa,
            :land => @scenario.plats.land).sample
    end
    
    return "Sänder ut " + @scenario.stralar.slumpa if rand(max) < 1
    
    return Tabell.fyll(EGENSKAPER, :farg => ALIENS_COLORS.sample).sample
  end
  
  # Tabell 20.7 - Livsmiljö
  def livsmiljo
    rnd = rand 100
    return 'I vatten'                         if rnd < 5
    return 'I ' + @scenario.rymdraket.material_floating if rnd < 10
    return 'Under stort tryck'                if rnd < 13
    return 'Under hög gravitation'            if rnd < 18
    return 'Vid jordliknande förhållanden'    if rnd < 28
    return 'I lava'                           if rnd < 32
    if rnd < 36
      himlakropp = HimlaKropp.new(@scenario, @planet)
      if himlakropp.planet.present? && !himlakropp.planet.befolkningar.include?(self.name)
        himlakropp.planet.befolkningar << self.name
      end
      return 'På ' + himlakropp.typ
    end
    return 'I hetta'                          if rnd < 40
    return 'På en isplanet'                   if rnd < 44
    return 'I absoluta nollpunkten'           if rnd < 48
    return 'I luften'                         if rnd < 57
    return 'Vid lågt tryck'                   if rnd < 61
    return 'I vakuum'                          if rnd < 65
    return "I #{%w(låg hög ingen).sample} gravitation" if rnd < 74
    return 'I en syre- och väteatmosfär'          if rnd < 78
    return 'I dimma'                          if rnd < 79
    return 'I radioaktivitet'                 if rnd < 83
    return 'Överallt'                         if rnd < 89
    return 'I grottor'                        if rnd < 94
    return 'I absolut mörker'                 if rnd < 97
    return "I magisk omgivning (#{@scenario.magi.slumpa(true)})"
  end
  
  def get_livsmiljo
    return self.livsmiljo + ' och ' + self.livsmiljo.sub(/\A./){|c| c.downcase} if rand(100) < 30
    return self.livsmiljo
  end
  
  # Tabell 20.9 - Fortplantning
  def get_fortplantning
    max = 77
    agg = FORTPLANTNINGSSATT.sample
    return "#{agg}har två olika kön"                  if rand(max) < 33
    return "#{agg}har #{rand(6)+2} kön"               if rand(max) < 10
    return "#{agg}har #{rand(40)+3} kön"              if rand(max) < 3
    return "#{agg}varje individ har #{rand(3)+2} kön" if rand(max) < 7
    return "Genom delning"                            if rand(max) < 7
    return "Varje individ bygger sin egen avkomma"    if rand(max) < 4
    return "De byggs och skapas av andra"            if rand(max) < 4
    return "#{agg}har ett kön (jungfrufödande)"       if rand(max) < 4
    return "Fortplantar sig inte"                     if rand(max) < 3
    if rand(max) < 2
      text ="#{agg}flerfasgenerationer. Olika varelser i varje cykel. Första generationen är " + self.name + '. Sedan följer '
      bems = Array.new
      (rand(4)+2).times do
        bem = @scenario.random_ras(self.name, self.is_befolkning?)
        if bem.fortplantning.present? && bem.fortplantning.include?('flerfasgen')
          bem = @scenario.ny_ras(self.is_befolkning?, false)
        end
        bems << bem
      end
      text << bems.map{ |bem| bem.name }.compact.join(', ')
      bems.each do |bem|
        bem.fortplantning = text
      end
      return text
    end
    return "#{agg}har två olika kön" 
  end
  
  # Tabell 20.10 - Dödshändelse
  def death
    rnd = rand 106
    extra =Tabell.fyll(FORE_DODEN, :vatska => @scenario.rymdraket.material_floating).sample
    return extra+'exploderar'                        if rnd < 6
    return extra+"exploderar till flygande fragment av #{@scenario.rymdraket.material_hard}" if rnd < 10
    return extra+'imploderar'                        if rnd < 16
    return extra+"smälter till #{@scenario.rymdraket.material_floating}" if rnd < 24
    return extra+"förgasas"                          if rnd < 29
    return extra+"förstenas"                         if rnd < 32
    return extra+"faller i bitar"                    if rnd < 35
    return extra+"blir en våt fläck"                 if rnd < 38
    return extra+"blir en frätande syrapöl"             if rnd < 44
    return extra+"#{%w(exploderar sprängs delas kvantsplittas fördelas).sample} till #{rand(6)+2} #{%w(mindre mindre argare större).sample} #{self.name}" if rnd < 48
    return extra+"töms på luft som en ballong" if rnd < 56
    return extra+"fattar eld"                        if rnd < 64
    return extra+"upplöses till stoft"               if rnd < 73
    if rnd < 76
      planet = @scenario.random_planet
      planet.attributes << "Sista vilan för alla #{self.name}"
      return extra+"förflyttas för en sista vila på #{planet.name}"
    end
    return extra+"teleporteras till #{@scenario.plats.slumpa}" if rnd < 77
    return extra+"faller ihop (vanlig död)"
  end
  
  
  # Tabell 20.11 - Förflyttning
  def movement
    rnd = rand 124
    return 'Går'                     if rnd < 15
    return 'Springer'                if rnd < 25
    return 'Hoppar'                  if rnd < 30
    return 'Studsar'                 if rnd < 35
    return 'Klättrar'                if rnd < 45
    return 'Svingar sig'                 if rnd < 50
    return 'Krälar'                  if rnd < 55
    return 'Slingrar sig'                if rnd < 60
    return 'Rullar'                  if rnd < 65
    return 'Ålar sig'                if rnd < 70
    return 'Flyger, tyngre än luft'  if rnd < 80
    return 'Glidflyger'              if rnd < 85
    return 'Flyger, lättare än luft' if rnd < 90
    return 'Gräver sig fram'         if rnd < 95
    return 'Voltar'                  if rnd < 100
    return 'Går'                     if rnd < 120
    return 'Teleporterar sig'
  end
  
  def set_no_skills
    how_many_times = 1
    how_many_times +=1 if rand(100) < 30
    how_many_times +=1 if rand(100) < 10
    how_many_times +=1 if rand(100) < 3
    @no_skills.uniq!
    while @no_skills.length < how_many_times
      no_skill = Bem.no_skill(@scenario)
      @no_skills << no_skill unless @no_skills.include? no_skill
    end
    @no_skills = @no_skills.map{|no_skill| Tabell.stor(no_skill)}.uniq
  end
  
  # Tabell 20.3 - Estetik
  def Bem.estetik(scenario)
    rnd = rand 100
    #  01-12 Äckliga
    #  13-27 Normala
    #  28-39 Vackra
    #  40-51 Överjordiskt sköna
    #  52-63 Osynliga
    #  64-75 Skräckinjagande
    #  76-87 Gulliga
    #  88-00 Maskinella
    return 'Riktigt fula'                 if rnd < 6
    return 'Äckliga'                      if rnd < 12
    return 'Normala'                      if rnd < 29
    return 'Anses vara vackra'            if rnd < 40
    return "Är #{%w(himmelskt övermänskligt otroligt sinligt smakfullt överjordiskt).sample} sköna" if rnd < 53
    return "Är mästare i kamouflage"       if rnd < 55
    return 'Är osynliga i vanligt ljus'   if rnd < 57
    return 'Syns inte i skuggor'          if rnd < 59
    return 'Svåra att se'                 if rnd < 63
    return Bem::HORRORS.sample.capitalize if rnd < 75
    return 'Gulliga'                      if rnd < 86
    return 'Söta'                      if rnd < 89
    return 'Maskinella'                   if rnd < 95
    return "Maskinlika"
  end
  
  # Tabell 20.8 - Livsåskådning
  def Bem.livsaskadning(scenario, singular = true, ond_ok = true)
    rnd = rand 100
    return singular ? 'ond' : 'onda' if rnd < 45 && ond_ok
    return singular ? 'god' : 'goda' if (rnd < 70 && ond_ok) || rnd < 10
    return singular ? "känslosam (#{scenario.annan_handelse.kanslor})" : "känslosamma (#{scenario.annan_handelse.kanslor})" if (rnd < 85 && ond_ok) || rnd < 60
    return singular ? 'neutral' : 'neutrala'  if (rnd < 96 && ond_ok) || rnd < 85
    return singular ? 'irrelevant' : 'irrelevanta'
  end
  
  # Nya slumpsaker
  def Bem.no_skill(scenario)
    return scenario.ofardighet.fran_robot_eller_android if rand(100) < CHANS_ROBOT_OFARDIGHET
    if rand(100) < 60
      return NO_SKILLS.sample
    end
    return "Sända ut " + scenario.stralar.slumpa     if rand(100) < 10
    return scenario.magi.slumpa(true)       if rand(100) < 10
    return scenario.psi.slumpa + ' (PSI)' if rand(100) < 10
    return scenario.mutation.mutera              if rand(100) < 10
    return 'Transmutera saker till ' + scenario.rymdraket.material_hard    if rand(100) < 2
    return 'Transmutera sig till ' + scenario.rymdraket.material_hard      if rand(100) < 4
    return 'Förvandla vätska till ' + scenario.rymdraket.material_floating if rand(100) < 4
    return 'Spruta ' + scenario.rymdraket.material_floating                if rand(100) < 4
    if rand(100) < 80
      return scenario.ofardighet.fyll(OVANLIGA_NO_SKILLS.sample)
    end
    return scenario.ofardighet.fyll(['Komma på lösning av scenario','Resa i tiden till %{tid}'].sample)
  end
end