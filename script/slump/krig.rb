# Tabell 3 - Krig. Krig är ofta förekommande
class Krig < Berattelse
  MAX_BESKRIVNA_PARTER = 4 # Fler parter än så räknas bara upp
  
  KRIGSTYPER = ['Krig','Krig','Krig','Krig','Inbördeskrig','Krig som egentligen är ett missförstånd','Hemligt krig','Krig som de deltagande inte känner till']
  
  # Hur kriget beskrivs. %{krig} är till exempel 'ett hemligt krig'
  KRIGET = ['Det är %{krig}, och det har pågått i %{antal} år. Ingen minns längre vem som började','Freden tog slut %{tid_sedan}, mitt under en konsert med %{musik}. Nu är det %{krig}',
            'På kartan ser det ut som en picknick. I verkligheten är det %{krig}','Kanonerna hörs ända hit, och fönstren skallrar. Det är %{krig}','Tidningarna kallar det en mindre meningsskiljaktighet. Alla andra kallar det %{krig}',
            'Gruppen skulle bara tanka rymdraketen, men landade mitt i %{ett_krig}']
  
  FRONTEN = ['Fronten har inte flyttat sig en meter på %{antal} dagar','Varje eftermiddag gör alla uppehåll för att träna %{idrott}','Fredsmäklarna har gått på lunch och inte kommit tillbaka','Skyttegravarna är fyllda av %{vatska}',
             'Båda flyglarna har gått vilse och anfallit %{flera_djur}','Soldaterna har börjat byta cigaretter mot %{sak}','Generalerna leder striden per brev, och posten är sen','I ingenmansland bor %{nagon}, som vägrar att flytta',
             'På nätterna hörs %{musik} från fiendens läger, och den är riktigt bra']
  
  # Vad gruppen skall göra. Texten 'Gruppen får i uppdrag att ...'
  UPPDRAG = ['smuggla ut %{personen} genom fronten','få alla att skriva på ett fredsavtal','stjäla ritningarna till ett vapen som skjuter %{stralar}','leverera %{sak} till andra sidan, utan att fråga varför','ta reda på vem som tjänar på kriget',
             'ordna en fotbollsmatch mellan skyttegravarna','hitta ett försvunnet kompani med %{soldater}','spränga ett hemligt förråd med %{krigsmateriel}','övertala %{personen} att byta sida','rädda %{antal} %{flera_djur} som har fastnat mellan linjerna']
  
  UPPDRAGSGIVARE = ['En general utan armé','%{Personen}','Ett barn med en vit flagga','En diplomat som inte vill säga sitt namn','Någon i den egna ledningen','Den lokala kvinnoföreningen','En %{robot}robot med sändebudsstatus']
  
  # Den som tjänar på kriget. Texten 'Hon ...'
  TJANAR = ['säljer %{krigsmateriel} till alla parter','köper upp slagfältet bit för bit, för det finns %{material} under det','spelar in allt och säljer biljetter till filmen','har slagit vad om hur länge det kan hålla på',
            'tänker ta över när alla andra är för trötta för att protestera','skickar falska order till alla generaler']
  
  ANFALLET = ['Det stora anfallet börjar %{frist}','%{Frist} används det hemliga vapnet för första gången, och det är %{krigsmateriel}','%{Frist} tar maten slut på alla sidor','%{Frist} löper vapenvilan ut']
  
  KRANGEL = ['Den som gav uppdraget arbetar för båda sidor','Fredsavtalet är redan påskrivet, men någon har gömt det','Om kriget tar slut vaknar %{gud}, som har sövts av kanonerna','Gruppens rymdraket är målad i fiendens färger',
             'En av parterna finns inte på riktigt','Soldaterna vill inte ha fred, för då måste de gå hem',
             'Generalerna på alla sidor är syskon, och grälet började vid en middag','Kriget finns med på ett schema, och nästa vecka skall alla byta sida',
             'Alla order kommer från en elektronhjärna som har slutat fungera för länge sedan','Båda sidor tror att gruppen är den andra sidans hemliga vapen',
             'Det finns bara ett enda vapen kvar, och parterna turas om','Den fredliga byn mitt på slagfältet, ledd av %{personen}, har vunnit alla slag hittills',
             'Den som vinner måste ta hand om %{land}, och det vill ingen','Ett barn är den enda som har läst krigsförklaringen, och där står något helt annat',
             'Soldaterna har bytt uniformer med varandra så många gånger att ingen vet vem som är vem']
  
  CHANS_TJANAR = 60 # Procents chans att det finns en skurk som tjänar på kriget
  
  # Kriget som huvuduppgift, berättat som en historia
  def berattelse
    self.ny_berattelse(rand(100) < CHANS_TJANAR ? @scenario.skurk.slumpa : nil)
    typ = KRIGSTYPER.sample
    @ord[:ett_krig] = 'ett ' + typ.sub(/\A./){|c| c.downcase}
    @ord[:krig] = typ == 'Krig' ? 'krig' : @ord[:ett_krig]
    antal, kommentar = self.antal_parter
    parter = Array.new([antal, MAX_BESKRIVNA_PARTER].min){ self.part }
    tjanar = self.stycke(["Den som tjänar mest på kriget är skurken #{@skurk.name}#{self.skurkens_yrke}", '%{Skurkhon} ' + TJANAR.sample] + self.tillhallet) if @skurk
    return self.historia([self.stycke([KRIGET.sample, 'Slagfältet är %{plats}', kommentar]), self.parterna(parter, antal), self.stycke([self.orsaken, FRONTEN.sample]),
                          self.stycke([UPPDRAGSGIVARE.sample + ' ber gruppen att ' + UPPDRAG.sample, ANFALLET.sample]), tjanar, self.komplikation(KRANGEL)])
  end
  
  # Vilka som slåss, med vad och på vilken sida
  def parterna(parter, antal)
    return nil if parter.empty?
    return self.stycke(["Den enda parten är #{parter.first}"]) if antal == 1
    return self.stycke(["På den ena sidan står #{parter.first}", "På den andra sidan står #{parter.last}"]) if antal == 2
    texter = parter.each_with_index.map{|part, i| "Den #{%w(första andra tredje fjärde)[i]} parten är #{part}"}
    return self.stycke(texter + [self.fler_parter(antal - parter.length), self.sidorna(antal)])
  end
  
  # Parterna som inte beskrivs, eller nil
  def fler_parter(fler)
    return fler > 0 ? "Dessutom deltar #{fler == 1 ? 'en part' : "#{fler} parter"} till" : nil
  end
  
  # Texten om hur många sidor det finns, eller nil om det är självklart
  def sidorna(antal)
    sidor = self.antal_sidor(antal)
    return nil if antal <= 2
    return sidor == 0 || sidor == antal ? 'Alla slåss mot alla' : (sidor == 1 ? 'Alla är på samma sida' : "Parterna slåss på #{sidor} sidor")
  end
  
  def orsaken
    orsak = self.krigsorsak
    return orsak =~ /\A(parterna|någon|en katastrof|några av de stridande)/ ? "Orsaken är att #{orsak}" : "Orsaken är #{orsak}"
  end
  
  # Ett helt krig som en lista med färdiga meningar
  def slumpa
    typ = KRIGSTYPER.sample
    antal, kommentar = self.antal_parter
    parter = Array.new([antal, MAX_BESKRIVNA_PARTER].min){ self.part }
    sidorna = self.sidorna(antal)
    orsaken = self.orsaken
    plats  = @scenario.plats.slumpa
    
    lines = ["#{typ} pågår", "Platsen är #{plats}"]
    lines << kommentar if kommentar.present?
    parter.each_with_index do |part, i|
      lines << (parter.length == 1 ? "Den enda parten är #{part}" : "Part #{i+1} är #{part}")
    end
    lines.concat [self.fler_parter(antal - parter.length), sidorna, orsaken]
    return lines.compact.map{|line| self.mening(line)}
  end
  
  # Tabell 3.2 - Parter
  def part
    ras = self.ras
    # En ensam skurk, ett monster eller en planet har trupper som slåss
    de = ras =~ /\A(rymdskurken|ett|en|den|planeten|månen|solen) / && ras !~ /\A(en armé|en gammal|en forskargrupp|den PSI-kunniga rasen)/ ? 'Trupperna' : 'De'
    return "#{ras}. #{de} är #{self.parttyp} och strider med #{self.krigsmateriel}"
  end
  
  # Tabell 3.2.1
  # Olika raser / folk och liknande som kan användas här och där. Mest som parter i krig.
  def ras
#    71-72 PSI-kunniga människor [Tab. 26] med ursprung från [Tab. 27.1]
    if rand(100) < 5
      skurkar = Array.new(rand(100) < 60 ? rand(6)+1 : 1){ @scenario.rymdskurk.slumpa.name }
      return "rymdskurken #{skurkar.first}" if skurkar.length == 1
      return "rymdskurkarna #{skurkar.join(', ')}"
    end
    return "en forskargrupp ledd av en #{@scenario.upptackt.vetenskapsman}" if rand(100) < 2
    return "en gammal invasionsarmé som försöker igen: #{@scenario.invasion.invasionsstyrka.chomp(',')}" if rand(100) < 5
    rnd = rand(100)
    if rnd < 13
      ras = @scenario.random_ras(nil, true)
      ras.attributes << "Anses vara rymdmonster"
      return "rymdmonsterrasen #{ras.name} på #{@scenario.plats.niva}"
    elsif rnd < 15
      ras = @scenario.ny_unik_ras
      ras.attributes << "Enstöringar"
      ras.attributes << "Fruktansvärda monster som kan terrorisera en hel planet"
      monster = Monster.new(:scenario => @scenario, :is_man => (rand(100) < 50), :is_ond => true, :typ => ras.name, :ar_rymdskurk => true, :skp_bonus => Monster.get_skp_bonus+25)
      monster.ras = ras
      @scenario.add_npc monster
      return "ett enskilt monster (#{monster.name}) av rasen #{ras.name}"
    elsif rnd < 17 # Rymdmonster, 1 st [Tab. 20]
      monster = Monster.overnat_varelse(:scenario => @scenario, :ar_rymdskurk => true, :skp_bonus => 40)
      @scenario.add_npc monster
      return "#{Tabell.en(monster.typ_text)} som heter #{monster.name}"
    elsif rnd < 24
      return "en armé av mutanter som #{@scenario.mutation.mutationsperiod} kan " + @scenario.mutation.slumpa
    elsif rnd < 45
      return "människor på #{@scenario.plats.niva}"
    elsif rnd < 59
      monster = Monster.overnat_varelse(:scenario => @scenario)
      monster.attributes << 'Exempel på befolkning'
      @scenario.add_npc monster
      return "övernaturliga varelser (#{monster.typ_text})"
    elsif rnd < 72
      return "människor från #{@scenario.plats.land} som kan PSI-kraften '#{@scenario.psi.slumpa}'"
    elsif rnd < 74
      bem = @scenario.random_ras(nil, false)
      psi = @scenario.psi.slumpa
      bem.attributes << "Kan PSI-kraften '#{psi}'"
      return "den PSI-kunniga rasen #{bem.name}, som kan '#{psi}'"
    elsif rnd < 80
      return "robotar (mest #{Person::ROBOTAR.sample}robotar), på #{@scenario.plats.niva}"
    elsif rnd < 83
      return "förklädda androider som låtsas vara människor"
    elsif rnd < 91
      return "magiker med #{@scenario.magi.slumpa(true)}"
    elsif rnd < 94
      return HimlaKropp.random(@scenario, nil)
    end
    return "maskiner som lyckas ta sig fram på #{@scenario.plats.niva}"
  end
  
  # Tabell 3.2.2 - Parter, typ. Texten 'De är ...'
  def parttyp
    rnd = rand(100)
    return "yrkessoldater (#{@scenario.soldater.slumpa})"                 if rnd < 5
    return "religiösa fanatiker (#{Bem.livsaskadning(@scenario, false)})" if rnd < 10
    return "mutanter som kan #{@scenario.mutation.mutera}"                if rnd < 12
    return 'rebeller'                                                     if rnd < 18
    return "folk från #{@scenario.plats.land}"                            if rnd < 21
    return "brottslingar ledda av #{@scenario.skurk.slumpa.name}"         if rnd < 25
    return 'hungriga'                                                     if rnd < 26
    return 'sinneslösa'                                                   if rnd < 27
    return "muterande (kan #{@scenario.mutation.mutera})"                 if rnd < 29
    return 'kreativt onda'                                                if rnd < 30
    return 'sadistiska'                                                   if rnd < 32
    return 'snälla'                                                       if rnd < 38
    return 'pacifistiska'                                                 if rnd < 40
    return 'tekniska genier'                                              if rnd < 41
    return 'filosofiska'                                                  if rnd < 44
    return 'esteter'                                                      if rnd < 45
    return "hjärnstyrda av #{@scenario.skurk.slumpa.name}"                if rnd < 46
    return 'hjärntvättade'                                                if rnd < 48
    return 'barbarer'                                                     if rnd < 50
    return 'förbipasserande'                                              if rnd < 51
    return 'stridslystna'                                                 if rnd < 54
    return 'kidnappade'                                                   if rnd < 55
    return 'pirater'                                                      if rnd < 58
    return 'filantroper'                                                  if rnd < 59
    return 'köpmän'                                                       if rnd < 62
    return 'försäljare'                                                   if rnd < 63
    return "imperiesoldater (#{@scenario.soldater.slumpa})"               if rnd < 69
    return 'imperiebyråkrater'                                            if rnd < 70
    return "federationstrupper (#{@scenario.soldater.slumpa})"            if rnd < 72
    return 'vilsekomna'                                                   if rnd < 73
    return 'missförstådda'                                                if rnd < 76
    return 'aktivister'                                                   if rnd < 79
    return 'oskyldig civilbefolkning'                                     if rnd < 84
    return 'gerillasoldater'                                              if rnd < 89
    return 'sinnessjuka'                                                  if rnd < 90
    return 'kannibaler'                                                   if rnd < 91
    return 'infödingar'                                                   if rnd < 93
    return 'hologram'                                                     if rnd < 94
    return @scenario.djur.slumpa(false)                                   if rnd < 95
    return "PSI-kunniga (#{@scenario.psi.flera(rand(2)+1)})"              if rnd < 96
    return 'drogade'                                                      if rnd < 98
    return 'vandrarfolk'
  end
  
  # Tabell 3.2.3 - Krigsmateriel (i plural)
  def krigsmateriel
    rnd = rand(100)
    return 'flygplan'                                                              if rnd < 3
    return 'laservapen'                                                            if rnd < 6
    return 'ubåtar'                                                                if rnd < 9
    return 'handeldvapen'                                                          if rnd < 12
    return 'kanoner'                                                               if rnd < 15
    return 'atombomber'                                                            if rnd < 18
    return 'raketer'                                                               if rnd < 21
    return 'rymdraketer'                                                           if rnd < 24
    return "flygande palats av #{@scenario.rymdraket.material_hard}"               if rnd < 27
    return 'amfibiefordon'                                                         if rnd < 30
    return 'styltgångare'                                                          if rnd < 33
    return @scenario.stralar.slumpa                                                if rnd < 36
    return 'gravbälten'                                                            if rnd < 39
    return "självmordstrupper (#{self.ras})"                                       if rnd < 42
    return 'lönnmördare'                                                           if rnd < 45
    return 'arkaiska handvapen (knivar, flintyxor med mera)'                       if rnd < 48
    return 'elektronhjärnor'                                                       if rnd < 51
    return 'naturkrafter'                                                          if rnd < 54
    return 'flappmobiler'                                                          if rnd < 57
    return 'raketstyltor'                                                          if rnd < 60
    return @scenario.sak.slumpa(false) + ' som används som vapen'                  if rnd < 63
    return @scenario.magi.slumpa(true)                                             if rnd < 66
    return 'bomber'                                                                if rnd < 69
    return "tränade #{@scenario.djur.slumpa(false)}"                               if rnd < 71
    return "ständigt nya uppfinningar från en #{@scenario.upptackt.vetenskapsman}" if rnd < 74
    return 'jättelika krigsrobotar'                                                if rnd < 77
    return "PSI-strålförstärkare (#{@scenario.psi.slumpa})"                        if rnd < 80
    return 'arkaiska missilvapen (pilbågar, spjut med mera)'                       if rnd < 83
    return 'fällor'                                                                if rnd < 86
    return 'propaganda och reklam'                                                 if rnd < 89
    return "strålpistoler (#{@scenario.stralar.slumpa})"                           if rnd < 93
    return "strålkanoner (#{@scenario.stralar.slumpa})"                            if rnd < 96
    return 'kontrollerad antimateria'                                              if rnd < 98
    return "slavrasen #{@scenario.random_ras(nil, false).name} utrustad med #{self.krigsmateriel}"
  end
  
  # Tabell 3.1 - Antalet parter i ett krig
  # Returnerar antalet parter och en beskrivning (eller nil om det inte är något speciellt)
  def antal_parter
    rnd = rand(100)
    return 1, nil if rnd < 5
    return 2, nil if rnd < 36
    return 3, nil if rnd < 46
    return 4, nil if rnd < 54
    return 5, nil if rnd < 61
    return 6, nil if rnd < 66
    return 2, 'Allt är ett missförstånd'                            if rnd < 71
    return rand(3)+3, 'Antalet parter växlar hela tiden'   if rnd < 75
    return self.antal_parter[0], 'Ingen vet hur många parterna är'  if rnd < 79
    return 0, 'Ingen deltar egentligen i kriget'                    if rnd < 83
    return rand(3)+2, 'Den sista parten är på väg in i kriget'      if rnd < 88
    return 2, 'Båda parterna är ickestridande'                      if rnd < 93
    return rand(20)+1, nil if rnd < 96
    return self.antal_parter[0], 'Kriget är hemligt'
  end
  
  # Tabell 3.4 - Antalet sidor. Kan aldrig bli fler än antalet parter
  def antal_sidor(parter = nil)
    rnd = rand(100)
    sidor   = 2 if rnd < 50
    sidor ||= 3 if rnd < 80
    sidor ||= 4 if rnd < 90
    sidor ||= 0 if rnd < 95
    sidor ||= rand(10)+1
    return parter.present? ? [sidor, parter].min : sidor
  end
  
  # Tabell 3.3 - Krigsorsaker
  def krigsorsak
    rnd = rand(100)
    return 'parterna inte gillar varandra'                                               if rnd < 5
    return "någon utomstående har #{self.elakhet}"                                       if rnd < 10
    return 'en släktfejd'                                                                if rnd < 15
    return "ett brott (#{@scenario.brott.text})"                                          if rnd < 20
    return "en katastrof har skett: #{@scenario.naturkatastrof.katastroftyp.chomp('.')}" if rnd < 25
    return 'hungersnöd'                                                                  if rnd < 30
    return "#{@scenario.stralar.slumpa} som sänds ut av skurken #{@scenario.skurk.slumpa.name}" if rnd < 35
    return 'parterna vill ha krig'                                                       if rnd < 40
    return "en tvist om resultatet i en tävling i #{@scenario.idrott.slumpa}"            if rnd < 45
    return "någon har hädat mot #{@scenario.overnaturligt.gudanamn}"                     if rnd < 54
    return "några av de stridande är #{self.nagra_ar}"
  end
  
  # Krigsorsaken som en bisats: 'eftersom ...'
  def krigsorsak_text
    orsak = self.krigsorsak
    return orsak if orsak =~ /\A(parterna|någon|en katastrof|några av de stridande)/
    return "det finns #{orsak}" if orsak =~ /\A(ett brott|en släktfejd|en tvist)/
    return "det råder #{orsak}" if orsak == 'hungersnöd'
    return "de påverkas av #{orsak}"
  end
  
  # Tabell 3.3.1 - Elakheter. Texten 'Någon har ...'
  def elakhet
    rnd = rand(100)
    return 'hädat mot dem'                                              if rnd < 13
    return 'lurat dem'                                                  if rnd < 26
    return "kidnappat en släkting till deras ledare (#{@scenario.offer.ledare})" if rnd < 38
    return "kidnappat #{@scenario.offer.offer_tabell}"                  if rnd < 50
    return 'spelat dem ett spratt'                                      if rnd < 62
    return 'retat dem'                                                  if rnd < 76
    return 'utfört ett bombattentat mot dem'                            if rnd < 90
    return "hemlig kontakt med den fientliga planeten #{@scenario.random_planet.name}"
  end
  
  # Tabell 3.3.2 - Några är. Texten 'De är ...'
  def nagra_ar
    rnd = rand(100)
    return 'hungriga'                                                     if rnd < 5
    return 'giriga'                                                       if rnd < 10
    return "skurkar ledda av #{@scenario.skurk.slumpa.name}"              if rnd < 15
    return 'avundsjuka'                                                   if rnd < 20
    return "ledda av #{@scenario.offer.ny_ledare(:is_ond => true, :onda_egenskaper => rand(4)+2).name}" if rnd < 25
    return 'galna'                                                        if rnd < 30
    return 'drabbade av masspsykos'                                       if rnd < 35
    return 'hypnotiserade'                                                if rnd < 40
    return 'onda'                                                         if rnd < 45
    return "överkänslosamma (#{@scenario.annan_handelse.kanslor})"        if rnd < 50
    return "religiösa fanatiker (#{Bem.livsaskadning(@scenario, false)})" if rnd < 55
    return 'ungdomsligister'                                              if rnd < 60
    return "idrottsfantaster (#{@scenario.idrott.slumpa})"                if rnd < 65
    return 'sexuellt perverterade'                                        if rnd < 70
    return "yrkeskrigare (#{@scenario.soldater.slumpa})"                  if rnd < 75
    return 'överrustade'                                                  if rnd < 80
    return 'starkare än alla andra'                                       if rnd < 85
    return "gudalika och #{Bem.livsaskadning(@scenario, false)}"          if rnd < 90
    return 'dumma'                                                        if rnd < 95
    return 'pacifister'
  end
end
