# Tabell 9 - Övernaturligt. Varelserna i tabell 9.1 finns i Monster
class Overnaturligt < Berattelse
  # Tecknen som kom innan det hände
  TECKEN = ['Det började med att alla klockor gick baklänges i exakt tretton minuter','Mjölken surnade i hela %{land} %{tid_sedan}, och ingen förstod varför','Hela natten gick %{flera_djur} runt i en stor ring',
            'Spåkvinnan på marknaden gav alla pengarna tillbaka och lämnade staden','Radion spelade %{musik} trots att sladden var utdragen','Ett barn ritade det hela redan förra veckan, och alla tyckte att det var en fin teckning',
            '%{Tid_sedan} slocknade alla stjärnor i några sekunder, som när någon blinkar','Alla i trakten hade samma dröm, och den handlade om %{djur}','I kyrkan grät statyerna %{vatska}']
  
  HANDER = ['Sedan hände det som inte får hända','Nu vet alla vad tecknen betydde','Experterna säger att det är omöjligt, men det händer ändå','Ingen vill säga det högt, men så här är det']
  
  STAMNING = ['Dimman ligger tät där, och den luktar %{vatska}','Hundarna vägrar att gå dit','Alla skuggor på platsen pekar åt fel håll','Kompasser pekar rakt ner i marken','Där är det alltid midnatt, vad klockan än visar',
              'Om man viskar där svarar någon','Blommorna där har vuxit ut till %{vaxter} på en enda natt','Där faller dammet uppåt']
  
  # Den som upptäcker det. Texten 'Hon ...'
  UPPTACKAREN = ['har inte slutat skratta sedan dess','har skrivit ner allt i en dagbok, men baklänges','vill ha betalt för att berätta','tror fortfarande att det är reklam för %{sak}','har fått helt vitt hår',
                 'har låst in sig tillsammans med %{flera_djur}','vet mer än %{personhon} vågar säga','talar numera bara ett språk som dog ut för %{antal} sekler sedan','har fått ett märke i handen som lyser i mörker']
  
  ORSAKER = ['%{Nagon} har läst högt ur en förbjuden bok för att få sova','%{Gud} har blivit väckt för tidigt','En besvärjelse med %{magi} har gått fel','%{Personen} har lånat %{sak} ur en grav och glömt att lämna tillbaka',
             'Stjärnorna står rätt för första gången på %{antal} tusen år','Det är ett gammalt löfte till %{gud} som ingen har hållit','%{Personen} byggde ett varuhus ovanpå en port till %{mytisk_plats}',
             'Ett barn önskade sig det i födelsedagspresent, och någon lyssnade']
  
  # Hur det går att stoppa
  BOTEMEDEL = ['Det går att stoppa med %{sak} av %{material}, men den måste smidas vid midnatt','Det krävs en ritual med %{vatska}, %{vaxter} och %{musik}, i rätt ordning','Någon måste be %{gud} om ursäkt, och mena det',
               'Det enda som hjälper är ett föremål som finns %{i_mytisk_plats}','Det upphör om någon besegrar %{monster} i %{idrott}','Någon måste gå in i en dröm och låsa dörren från insidan',
               'Det som har gått sönder kan bara lagas av %{personen}, som inte tror på övernaturliga saker']
  
  # Vad som händer annars
  ANNARS = ['öppnas porten till %{mytisk_plats} på vid gavel','vaknar %{gud} på dåligt humör','blir alla %{i_land} till skuggor','sprider det sig till alla som har hört talas om det','glömmer hela världen att det någonsin har varit annorlunda',
            'får natten aldrig något slut']
  
  KRANGEL = ['En sekt som dyrkar %{gud} vill att det skall fortsätta','Den som försöker stoppa det börjar själv att förvandlas','%{Personen} säljer biljetter till platsen och vill inte att det tar slut','Det är något i gruppens egen packning som drar det till sig',
             'Det som alla är rädda för är bara en budbärare. Det som den varnar för är värre','Allt det här har hänt förut, och då var det gruppen som orsakade det',
             'Det övernaturliga är rädd för gruppen och vill bara vara i fred','En präst, en häxa och en vetenskapsman är oense om vad det är, och alla tre har fel',
             'Varje gång någon säger dess namn blir det starkare, och namnet är mycket vanligt',
             'Det enda som skyddar är %{vaxter}, och %{personen} har köpt upp alla','Det går bara att se i en spegel',
             'En av hjältarna är släkt med det, på farmors sida','Det kräver att få tala med någon som har varit död i %{antal} år','Spökena har bildat fackförening',
             'Den som stoppar det måste ta dess plats']
  
  ONDA_TITLAR = ['Den Dolda Mästaren','Mörkrets härskare','Galenskapens försvarare','Demonhärskaren','Smärtans bemästrare','Pestspridaren','Dödsriddaren',
                 'Ondskans vänstra hand','Demonernas portal','Den mörka maktens ledsagare','Krigets banerförare','Smärtbevararen']
  
  # Tabell 9 - Övernaturligt
  def slumpa
    handelse = self.text
    return [handelse, self.platsen(handelse), "Den som upptäcker det är #{@scenario.roll(@scenario.upptackt.persontyp)}"].compact.map{|line| self.mening(line)} +
           @scenario.vittne.slumpa(:overnaturligt)
  end
  
  # Det övernaturliga som huvuduppgift, berättat som en historia
  def berattelse
    self.ny_berattelse
    handelse   = self.text
    upptackare = self.ny_inblandad('Upptäckte något övernaturligt')
    upptackt   = self.stycke([self.platsen(handelse), STAMNING.sample, "Den första som förstod vad som hände var #{self.namn_och_yrke(upptackare)}", '%{Personhon} ' + UPPTACKAREN.sample])
    return self.historia([self.stycke([TECKEN.sample, "#{HANDER.sample}: #{handelse}"]), upptackt, self.stycke([ORSAKER.sample, BOTEMEDEL.sample, '%{Frist} är det för sent. Då ' + ANNARS.sample]),
                          self.komplikation(KRANGEL)]) + @scenario.vittne.slumpa(:overnaturligt)
  end
  
  # Var det händer. Blir nil när händelsen redan säger det
  def platsen(handelse)
    return nil if handelse =~ /i en småstad|(\A|drabbar |oskyldiga |befolkningen på |över hela )planeten /
    return "Platsen är #{@scenario.plats.slumpa}"
  end
  
  # Tabell 9 - Övernaturligt. Bara själva händelsen
  def text
    rnd = rand(100)
    return "en övernaturlig varelse (#{self.monstertyp}) härjar i en småstad #{@scenario.plats.i(@scenario.plats.land)}" if rnd < 4
    return "en övernaturlig varelse (#{self.monstertyp}) besätter #{@scenario.roll(@scenario.upptackt.persontyp)}" if rnd < 8
    return "en #{%w(mikroskopisk liten medelstor stor gigantisk).sample} sak (#{@scenario.sak.slumpa(false)}) materialiseras ur intet" if rnd < 11
    return "skuggan av #{@scenario.roll(@scenario.upptackt.persontyp)} attackerar #{@scenario.offer.offer_tabell}" if rnd < 14
    return "#{@scenario.roll(@scenario.upptackt.persontyp)} förvandlas till #{Tabell.en(@scenario.djur.slumpa(true))}" if rnd < 17
    return "#{self.gudanamn} straffar den genomonda skurken #{@scenario.skurk.slumpa.name}" if rnd < 20
    return "ett monster (#{self.monstertyp}) går till attack"                               if rnd < 24
    return "två monster (#{self.monstertyp} och #{self.monstertyp}) slåss med varandra på en oskyldig plats" if rnd < 28
    return "ett övernaturligt monster (#{self.monstertyp}) ingriper för en av parterna i ett krig" if rnd < 31
    return "okontrollerbara poltergeistfenomen drabbar planeten #{@scenario.random_planet.name}" if rnd < 34
    return "ett monster (#{self.monstertyp}) besätter ledaren #{@scenario.offer.ny_ledare.name}" if rnd < 36
    return "ett monster (#{self.monstertyp}) börjar #{@scenario.mutation.mutera.sub(/\A./){|c| c.downcase}}" if rnd < 38
    return "mekaniska och elektriska anordningar blir besatta av monster (#{self.monstertyp})" if rnd < 40
    return "en armé av #{rand(100)+1} monster, bland annat #{self.monstertyp}, försöker ta över platsen" if rnd < 43
    return "ett gäng på #{rand(100)+2} dvärgar underminerar platsen med tunnlar"            if rnd < 46
    return "planeten #{@scenario.random_planet.name} blir platt och allt vatten rinner av den" if rnd < 48
    return "#{@scenario.roll(@scenario.upptackt.persontyp)} får mental kontakt med magiker under jorden, som kan #{@scenario.magi.slumpa(true)}" if rnd < 50
    return "ett föremål (#{@scenario.sak.slumpa(false)}) börjar levitera"                       if rnd < 52
    return 'hela platsen börjar levitera'                                                   if rnd < 54
    return "planeten #{@scenario.random_planet.name} vänds ut och in"                       if rnd < 56
    return "helvetets portar öppnas av en magiker med #{@scenario.magi.slumpa(true)}"       if rnd < 58
    return "en ond magiker med #{@scenario.magi.slumpa(true)} drar ner vreden från #{self.gudanamn} över hela planeten #{@scenario.random_planet.name}" if rnd < 60
    return "en portal för gruppen till en drömvärld, som de måste hitta ut ur. I drömvärlden händer följande: #{@scenario.handelse_text(@scenario.bihandelse)}" if rnd < 62
    return "befolkningen på planeten #{@scenario.random_planet.name} börjar förvandlas till monster (#{self.monstertyp}) av en ond magiker" if rnd < 64
    return 'alla döda på platsen börjar komma till liv'                                     if rnd < 68
    return "två gudapanteoner blir arga på varandra och börjar slåss på den oskyldiga planeten #{@scenario.random_planet.name}, eftersom #{@scenario.krig.krigsorsak_text}" if rnd < 71
    return 'intelligensätande spöken gör folk dumma och äckliga'                            if rnd < 74
    return "domens dag börjar, eftersom någon har hädat (#{@scenario.krig.ras})"            if rnd < 77
    return "#{@scenario.roll(@scenario.upptackt.persontyp)} föder en avkomma till en övernaturlig varelse (#{self.monstertyp})" if rnd < 80
    return "#{@scenario.roll(@scenario.upptackt.persontyp)} föder ett barn till #{self.gudanamn}" if rnd < 83
    return "ett regn av #{@scenario.rymdraket.material_floating} hotar att dränka platsen"  if rnd < 86
    return "ett regn av lila stenar förvandlar alla de träffar till monster (#{self.monstertyp})" if rnd < 89
    return "#{@scenario.roll(@scenario.upptackt.persontyp)} får kraftigt ökade PSI-egenskaper (#{@scenario.psi.flera(rand(6)+rand(6)+3)})" if rnd < 92
    return 'mystiska meddelanden förmedlas via nedtrampat gräs'                             if rnd < 95
    return "#{@scenario.roll(@scenario.upptackt.persontyp)} börjar sända ut #{@scenario.stralar.slumpa} under en seans" if rnd < 98
    return "#{@scenario.roll(@scenario.upptackt.persontyp)} kommer i närheten av en demon och blir ond"
  end
  
  # Bara typen av övernaturlig varelse
  def monstertyp
    return Monster.overnat_varelse({:scenario => @scenario, :stubb => true}).typ_text
  end
  
  # Tabell 9.2 - Ond Gud
  def ond_gud
    gudar = ['Shub-Niggurath med de tusen unga (+800 SkP)','Shudde M’ell, jordbävningarnas härskare (+200 SkP)','Tsathogghua, en mörk klet (+800 SkP)']
    gudar.concat ['Yog-Sotthoth, alltets väktare (+80000 SkP)','Azathoth, den galne demonsultanen (+80000 SkP)','Cthulhu, den store (+1100 SkP)']
    gudar.concat ['Cthugha, eldvarelsen (+800 SkP)','Hastur, den onämnbare, häxornas härskare (+1100 SkP)','Ithaqua, Vindmakaren (+800 SkP)']
    gudar.concat ['Thoth, de dödas mörke ledsagare (+800 SkP)','Anubis, underjordens härskare (+700 SkP)','Ra, den brännande solens gud - styrka, kraft (+1000 SkP)']
    gudar.concat ['Seth, ondskans härskare, öknen, fienden (+1100 SkP)','Aapep, alla civilisationers fiende, jätteormen (+1000 SkP)']
    gudar.concat ['Amam, hjärtslukare, dödar alla skyldiga (+400 SkP)','Sekhmet, krigs- och ökengudinnan, lejon (+400 SkP)','Zeus, åskguden (+2000 SkP)']
    gudar.concat ['Kronos, tiden som äter allt, entropin (+3000 SkP)','Saturnus, ond jordgud som äter barn (+3000 SkP)','Poseidon, stormarnas härskare (+600 SkP)']
    gudar.concat ['Hades, underjordens gud (+1100 SkP)','Mars, krigsguden (+800 SkP)','Hecate, dödsgudinnan (+800 SkP)']
    gudar.concat ['Typhon, upprorsmakaren, förintaren, krossaren (+900 SkP)','Loke, ränksmidaren, eldgud (+1100 SkP)','Oden, dödshärskaren (+2000 SkP)']
    gudar.concat ['Surtur, eldjättarnas onde härskare, gigantisk (+400 SkP)','Hel, underjordens gudinna (+800 SkP)','Utgårda-Loke, listigast av jättar (+1100 SkP)']
    gudar.concat ['Fenrisulven, stor varg, ragnaröksgud (+1100 SkP)','Midgårdsormen, jättestor orm, käkar sig själv (+300 SkP)','Trym, stor, dum, ond jätte (+100 SkP)']
    gudar.concat ['Yama, de dödas härskare, använder Zombier (+1000 SkP)','Kali, dödsgudinnan (+1100 SkP)','Shiva, alltets förstörare (+2000 SkP)']
    gudar.concat ['Rudra, stormgud, dödsgud, sjukdomars gud (+400 SkP)','Garuda, åskfågeln (+80 SkP)','Hari-hara, den ultimata goda förstörelsen (+3000 SkP)']
    gudar.concat ['Ratri, nattens, tjuvarnas och rånarnas gudinna (+300 SkP)','Ahriman, det mörkas princip (+2000 SkP)','Mictlantecuhtli, dödsgud (+800 SkP)']
    gudar.concat ['Ah Puch, mayansk dödsgud (+800 SkP)','Ixchel, regngudinna (+300 SkP)','Huhueteotl, eldgud (+400 SkP)']
    gudar.concat ['Old Man Coyote, lurendrejare, trixare (+1100 SkP)','Malsum, Glooskaps bror, jätteond (+4000 SkP)','Nimrod, äregirighetens personifikation, himmelns utmanare (+80 SkP)']
    gudar.concat ['Demiurgen, världsalltets onde urkraft, skaparen, jätteond (+80000 SkP)','Djävulen (+3000 SkP)','Antikrist, djävulens son på jorden (+1100 SkP)']
    gudar.concat ['Baal, gammal ond gud som bränner barn i sin järnmage (+1100 SkP)','Beelsebub, flugornas herre (+800 SkP)']
    gudar.concat ['Lucifer, morgonstjärnan, himmelns rebell (+4000 SkP)','Satan, han med svans och horn (+1100 SkP)','Morfeus, drömhärskaren (+800 SkP)']
    gudar.concat ['Baron Samedi, voodoo, korsvägarnas herre, ond magigud, har hög hatt (+800 SkP)','Sedna, grönländsk dödsgudinna (+1100 SkP)']
    gudar.concat ['Skuggan av en häst, intets gudomlighet (+800 SkP)','Erlik, sibirisk fallen ängel (+300 SkP)','Tiamat, babylonisk kaosdrake (+1400 SkP)']
    gudar.concat ['Arawn, keltisk dödsgud (+1100 SkP)','Louhi, gammal häxa, den största i världen (+300 SkP)','Kiputytto, sjukdoms- och pestmoder (+1100 SkP)']
    gudar.concat ['Loviatar, vacker smärtgivande gudinna (+800 SkP)','Tuonetar, underjordens gudinna, fruktansvärt ful (+1200 SkP)']
    gudar.concat ['Tuoni, Tuonetars make, inte vacker heller (+800 SkP)']
    return gudar.sample if rand(100) < 95
    atribute = ONDA_TITLAR.sample
    ond = rand(100) < 90
    attributes = ['Dyrkas av några som ' + atribute]
    attributes << 'Inte så ond som många antar' unless ond
    skp = ond ? rand(201) : -rand(11)
    person = @scenario.ny_person(:attributes => attributes, :skp_bonus => skp, :is_ond => ond)
    return person.name + ', ' + atribute + ' (+100 SkP)'
  end
  
  # Namnet på en ond gud, utan skurkpoäng och med titeln inom parentes: 'Kronos (tiden som äter allt, entropin)'
  def gudanamn
    return self.ond_gud.sub(/ \(\+\d+ SkP\)/, '').sub(/, (.*)\z/, ' (\1)')
  end
end
