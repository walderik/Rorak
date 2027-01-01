# Tabell 10 - Annan händelse
class AnnanHandelse < Tabell
  FEELINGS       = %w(kärlek hat sorg förälskelse maktbegär dominans ilska glädje beskyddarinstinkt upphetsning rädsla skräck trötthet empati vrede oro likgiltighet)
  
  # Tabell 10.4 - Tidshopp
  TIDSHOPP = ['Sherlock Holmes London','Odysséns tid','Napoleons Frankrike','Iliaden (Trojas fall)','Platons Grekland','Djingis Khans Mongoliet','Faraonernas Egypten',
              'ett vikingatåg','Vilda Västern med alla berömda skurkar','medeltiden med riddare och alkemister','Cyrano de Bergeracs Paris','Neros Rom',
              'pirateran med Kapten Blod och gänget','Hitlertyskland','Kommunistryssland','korstågen med Rikard Lejonhjärta','Robin Hoods England','Padmasambhavas Tibet',
              'Buddhas Indien','Jesus Jerusalem']
  
  # Tabell 10.5 - Livets mening
  LIVETS_MENING = ['Bibeln','fågelsträck','rätt kost','en balanserad livshållning','den inneboende synergin i varandet och vetandet','en gammal möglig bok','stjärnornas läge',
                   'medvetandets inre skikt','tidigare liv','rekursivt leverne','11:11','god mat och glad sång','harmoni och kärlek','kreativt skapande','valars sång','pengar',
                   'det första gryende morgonljuset','den ständigt överlevande klättrande kampen','Rödluvan och Vargen','sökandet efter vishet i sig','varandet framför vetandet',
                   'vetandet framför varandet','en god natts sömn efter en god dags hårt och dygdigt arbete','renlighet','att vörda Gud i evinnerligheters evinnerligheter',
                   'att ta det piano','sex','varje gruskorn','den inneboende heligheten i talet 7','atomernas sång']
  
  # Tabell 10 - Annan händelse
  def slumpa
    return [self.text, "Situationen är #{self.situation}", "Platsen är #{@scenario.plats.slumpa}"].map{|line| self.mening(line)}
  end
  
  # Tabell 10 - Annan händelse. Bara själva händelsen
  def text
    rnd = rand(101)
    return "en revolt mot en #{@scenario.offer.ledare}"                              if rnd < 1
    return "ett ingripande av en gudomlighet (#{@scenario.overnaturligt.gudanamn})"  if rnd < 2
    return "en middag hos #{@scenario.roll(@scenario.upptackt.persontyp)}"           if rnd < 3
    return 'byråkratiskt hårklyveri'                                                 if rnd < 4
    return "skurken #{@scenario.skurk.slumpa.name} lurar en av hjältarna till ett nytt jobb som #{@scenario.upptackt.persontyp}" if rnd < 5
    return "sällskapsresebekymmer (#{@scenario.krig.ras})"                           if rnd < 6
    return "en intervju med #{@scenario.roll(@scenario.upptackt.persontyp)}"         if rnd < 7
    return "olympiska spel i #{Array.new(rand(4)+2){ @scenario.idrott.slumpa }.uniq.join(', ')}" if rnd < 8
    return "gruppen blir anklagad för ett brott (#{@scenario.brott.text}) mot #{@scenario.offer.offer_tabell}" if rnd < 9
    return "en ond hemlighet ur det förflutna för #{@scenario.roll(@scenario.upptackt.persontyp)}: #{@scenario.brott.text}" if rnd < 10
    return "en i gruppen har en dröm som känns som ett helt äventyr: #{@scenario.handelse_text(@scenario.bihandelse)}" if rnd < 11
    return "gruppen hamnar i en annan dimension, som är som ett annat rollspelssystem. Där händer följande: #{@scenario.handelse_text(@scenario.scenarioide)}" if rnd < 12
    return "mänskligheten ställs inför rätta av den hypermäktiga rasen #{@scenario.random_ras(nil, false).name}" if rnd < 13
    return "gruppen får ett heligt uppdrag från en gud. Det gäller följande: #{@scenario.handelse_text(@scenario.scenarioide)}" if rnd < 14
    return 'gruppen fastnar i ett rekursivt, grovhugget, naturalistiskt och existentialistiskt drama' if rnd < 15
    return "gruppen är med i Dolda kameran, som har iscensatt följande: #{@scenario.handelse_text(@scenario.bihandelse)}" if rnd < 16
    return "gruppen har ekonomiska bekymmer. De kan tjäna pengar på att ta sig an följande: #{@scenario.handelse_text(@scenario.scenarioide)}" if rnd < 17
    return 'gruppen ställs inför ett fruktansvärt val'                               if rnd < 22
    return "gruppen möter #{@scenario.roll(@scenario.upptackt.persontyp)}, vars känslor (#{self.kanslor}) gäller rasen #{@scenario.random_ras(nil, false).name}" if rnd < 23
    return "gruppen möter #{@scenario.roll(@scenario.upptackt.persontyp)}, vars känslor (#{self.kanslor}) gäller ett monster (#{@scenario.overnaturligt.monstertyp})" if rnd < 24
    return "en musiktävling (#{@scenario.musik.slumpa}) mellan #{@scenario.plats.land_el_planet} och #{@scenario.plats.land_el_planet}" if rnd < 25
    return "ett bombattentat mot #{@scenario.offer.offer_tabell}"                    if rnd < 26
    return "en turistraket nödlandar vid #{HimlaKropp.random(@scenario)}"            if rnd < 27
    return 'fredssamtal för att avsluta ett krig'                                    if rnd < 28
    return "gruppen blir utmanad av #{@scenario.roll(@scenario.upptackt.persontyp)}" if rnd < 29
    return 'en solförmörkelse'                                                       if rnd < 30
    return "ett kometregn över planeten #{@scenario.random_planet.name}"             if rnd < 31
    return 'någon i gruppen fyller år'                                               if rnd < 32
    return "ledaren för #{@scenario.plats.land}, #{@scenario.offer.ny_ledare(:onda_egenskaper => 1).name}, får en ond egenskap" if rnd < 33
    return "hjältarna tar jobb på en filminspelning för att betala av sina studielån. Filmen handlar om följande: #{@scenario.handelse_text(@scenario.scenarioide)}" if rnd < 34
    return 'rymdraketen invaderas av små, snabbt förökande lämlar'                   if rnd < 35
    return 'problem med självutlösande larm'                                         if rnd < 36
    return 'telefonsystemet vägrar koppla rätt'                                      if rnd < 37
    return "gruppen sitter fast i en trafikstockning på väg till ett uppdrag. Uppdraget gäller följande: #{@scenario.handelse_text(@scenario.scenarioide)}" if rnd < 38
    return "gruppen hamnar i en annan dimension och måste ta en svår och krokig väg till #{@scenario.plats.mytisk_plats}" if rnd < 39
    return "någon i gruppen är egentligen en ond varelse (#{@scenario.overnaturligt.monstertyp}), utan att veta om det" if rnd < 40
    if rnd < 44
      person = @scenario.ny_person(:is_man => false, :yrke => @scenario.upptackt.persontyp)
      text, sant = self.pastaende
      return "#{person.name} #{text}. Det är #{sant ? 'sant' : 'lögn'}"
    end
    return 'alla blir smittade och förvandlas till varulvar'                      if rnd < 45
    return 'gruppen tvingas flytta sin bas, eftersom de har gjort sig impopulära' if rnd < 46
    return 'alla vapen förklaras olagliga och ska smidas om till plogbillar'      if rnd < 47
    return "vetenskap förklaras vara häxeri, och vetenskapsmän jagas, bland annat #{@scenario.roll(@scenario.upptackt.vetenskapsman)}" if rnd < 48
    if rnd < 55
      inblandad = self.inblandning
      text = "gruppen gör ett tidshopp till #{self.tidshopp}"
      text += ", där #{inblandad} också är inblandad" if inblandad.present?
      return text
    end
    return 'gruppen förflyttas till en värld som är som en tecknad film'               if rnd < 56
    return 'världens alla hundar kommer fram och vill ha mat av gruppen'               if rnd < 57
    return "gruppen blir hjärnzappad av #{@scenario.stralar.slumpa}"                   if rnd < 58
    return 'Lilith och Babylons sköka bildar ett kvinnosaksförbund som utnämner gruppen till favorithatobjekt' if rnd < 59
    return 'en ekonomisk depression'                                                   if rnd < 60
    return 'gruppen hamnar på adresslistan för en massa skräpig reklam'                if rnd < 61
    return "en djurart (#{@scenario.djur.slumpa(false)}) är utrotningshotad"           if rnd < 62
    return 'en nedläggningshotad cirkus ber gruppen om hjälp med en schysst akt'       if rnd < 63
    return 'gruppen hamnar i en tidsloop och möter sig själva, som gör konstiga saker' if rnd < 64
    return 'en universell revisor börjar förklara bort gruppens existens'              if rnd < 65
    return 'ett kosmiskt moln gör alla andra människor minst lika bra som gruppen'     if rnd < 66
    return "en person från #{self.tidshopp} har hamnat fel och vill ha hjälp"          if rnd < 67
    return 'gruppen fastnar i en stötvis tidssvacka, där de först måste berätta vad de ska göra och sedan inte kan påverka det' if rnd < 68
    return 'ingenting händer, så spela ett annat spel i stället'                       if rnd < 69
    return 'en konferens för psykopatiska mördarpatologer'                             if rnd < 70
    if rnd < 71
      namn = Array.new(3){ @scenario.rymdskurk.slumpa.name }
      return "en konferens för #{rand(10)+rand(10)+rand(10)+rand(10)+4} rymdskurkar, bland annat #{namn.join(', ')}"
    end
    if rnd < 72
      namn = Array.new(3){ @scenario.overnaturligt.gudanamn }.uniq
      return "en konferens för #{rand(10)+3} onda gudar, bland annat #{namn.join(' och ')}"
    end
    return 'gruppen åker på en rymdhjältekonferens'                                 if rnd < 73
    return 'den heliga Graalen är förlorad'                                         if rnd < 74
    return 'gruppen dras in i det långa sökandet efter den hemliga platsen Agharta' if rnd < 75
    return 'en gud ger gruppen den hemska uppgiften att räkna alla stenar i Wales'  if rnd < 76
    return 'gruppen krymper'                                                        if rnd < 77
    return "gruppen blir hjärnzappad av en deppstråle"                              if rnd < 78
    return "gruppen upptäcker att hemska saker händer omkring dem, som ingen annan ser: #{@scenario.handelse_text(@scenario.scenarioide)}" if rnd < 84
    return 'hjärnorna hos gruppen börjar mögla, så att alla förlorar en Färdighetspoäng varje halvtimme' if rnd < 85
    return 'gruppen får ett dåligt rykte'                                           if rnd < 86
    return "den gamla skurken #{@scenario.skurk.slumpa.name} kommer tillbaka till livet och vill hämnas på hjältarna" if rnd < 92
    return "gruppen hittar livets mening (#{self.livets_mening}) och beger sig mot #{@scenario.plats.land_el_planet}. Drivkraften är #{self.situation}"
  end
  
  # Tabell 10.1 - Situationer
  def situation(enkel = false)
    rnd = rand(enkel ? 93 : 100)
    return 'estetisk'                      if rnd < 8
    return 'filosofisk'                    if rnd < 16
    return 'religiös'                      if rnd < 24
    return 'juridisk'                      if rnd < 32
    return 'moralisk'                      if rnd < 40
    return 'politisk'                      if rnd < 48
    return 'logisk'                        if rnd < 55
    return 'humanitär'                     if rnd < 63
    return 'diplomatisk'                   if rnd < 70
    return "känslomässig (#{self.kanslor})" if rnd < 78
    return 'livsavgörande'                 if rnd < 86
    return 'humoristisk'                   if rnd < 93
    # Kombination av 1D6 situationer
    return Array.new(rand(6)+1){ self.situation(true) }.uniq.join(' och ')
  end
  
  # Tabell 10.2 - Känslor
  def kanslor
    return FEELINGS.sample
  end
  
  # Tabell 10.3 - Påstående. Returnerar texten 'påstår att hon ...' och om det är sant
  def pastaende
    return "påstår att hon #{self.pastaende_text}", self.sanning?
  end
  
  def pastaende_text
    rnd = rand(100)
    return 'är en försvunnen släkting till någon i gruppen'                  if rnd < 7
    return 'är gift med någon i gruppen, som trodde att hon var död'         if rnd < 14
    return 'har barn med någon i gruppen'                                    if rnd < 21
    return 'är arvsförmedlare'                                               if rnd < 27
    return 'är hjälteagent'                                                  if rnd < 33
    return "har hittat en försvunnen släkting till någon i gruppen vid #{@scenario.plats.slumpa}" if rnd < 40
    return "är någon i gruppen, reinkarnerad i en ny kropp efter en hemsk händelse (#{@scenario.handelse_text(@scenario.bihandelse)})" if rnd < 46
    return 'är döden, som kommer för att hämta någon i gruppen'              if rnd < 52
    return "är besatt av något ont (#{@scenario.overnaturligt.monstertyp})"  if rnd < 59
    return "kommer från #{@scenario.plats.mytisk_plats} och inte hittar hem" if rnd < 67
    return 'är dödssjuk och behöver hjälp'                                   if rnd < 74
    return 'vet att hjältarna bara är deltagare i ett spel i en virtuell verklighet, som liknar en dålig SF-roman, och att de måste vakna innan de fastnar för alltid' if rnd < 81
    return 'är Guds ljustekniker och har tappat bort en stjärna'             if rnd < 87
    return 'har blivit spådd att mörda påven'                                if rnd < 93
    return "är utsänd av en gud (#{Bem.livsaskadning(@scenario)})"
  end
  
  # Tabell 10.3.1 - Lögn/Sanning. Sant om påståendet är sant
  def sanning?
    return rand(100) >= 50
  end
  
  # Tabell 10.4 - Tidshopp. Vart man hamnar
  def tidshopp
    rnd = rand(100)
    return "en tid på #{@scenario.plats.niva}" if rnd < 12
    return "år #{(rand(20)+1)*100 + rand(100)+1 - 100}"      if rnd < 16
    return "år #{(rand(100)+1)*100 + rand(100)+1 + 2000}"    if rnd < 20
    return TIDSHOPP.sample
  end
  
  # Tabell 10.4.1 - Inblandning. Returnerar nil om ingen är inblandad
  def inblandning
    rnd = rand(100)
    return nil                                                           if rnd < 50
    return "skurken #{@scenario.skurk.slumpa.name} från nutiden"         if rnd < 75
    return "rymdskurken #{@scenario.rymdskurk.slumpa.name} från nutiden" if rnd < 90
    return "en varelse av rasen #{@scenario.random_ras(nil, false).name}"                 if rnd < 97
    return "en tidsfarare från en tid på #{@scenario.plats.niva}"
  end
  
  # Tabell 10.5 - Livets mening. Var man kan hitta den
  def livets_mening
    rnd = rand(100)
    return "en kille vid namn Sölve från #{@scenario.plats.slumpa}" if rnd < 3
    return "att spela #{@scenario.musik.slumpa}"                    if rnd < 6
    return "magi (#{@scenario.magi.slumpa(true)})"                  if rnd < 10
    return LIVETS_MENING.sample
  end
end
