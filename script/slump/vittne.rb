# Vittnen till kidnappningar, brott och övernaturliga händelser. Finns inte i boken
#
# Ett vittnesmål har fyra delar: hur vittnet råkade se det, vad det såg, hur det berättar och hur sant det är
class Vittne < Tabell
  CHANS = 70 # Procents chans att en händelse har vittnen
  
  # Texten 'Kalle Svensson (kock) ...'
  HUR_DET_KOM_SIG = ['var på väg hem från ett nattpass','kunde inte sova och tittade ut genom fönstret','letade efter %{djur} som hade rymt','hade somnat bredvid %{mobel}',
                     'provade en ny kikare','lyssnade på %{musik} på sin bakelitradio','höll på att träna %{idrott}','reparerade sin rymdraket','var ute med soporna',
                     'väntade på en försenad rymdbuss','var ute och smygrökte','jagade en mygga med strålpistol','hängde tvätt','satt på ett tak och åt en smörgås',
                     'hade gått vilse med kartan upp och ner','skulle just begå ett eget brott','var på väg till en hemlig kärleksträff','försökte sälja %{sak} till grannarna',
                     'fotograferade %{himlakropp}','matade %{insekter}','rastade %{djur}','övade %{magi}','hade just kommit tillbaka från %{tid}',
                     'var på flykt undan %{monster}','tvättade en rymdraket som %{raketattribut}','letade efter livets mening (%{mening})',
                     'gjorde en staty av %{material}','hällde ut %{vatska} i smyg','skulle just offra till %{gud}','satt hemma %{plats} och såg allt genom ett teleskop',
                     'såg det hela med PSI-kraften %{psi}','gömde sig för en grupp %{soldater}','drömde om en resa till %{mytisk_plats}','testade en apparat som sänder ut %{stralar}','satt fast i en hiss med glasväggar','övade på att vara osynlig','hade just tappat sina glasögon']
  
  # Texten 'Hon ...'
  SAG_KIDNAPPNING = ['såg en rymdraket försvinna i hög fart med släckta lyktor','hörde ett högt skrik och sedan ett elakt skratt','såg ett starkt sken, och sedan var allt borta',
                     'såg maskerade figurer som hade väldigt bråttom','hittade %{sak} som kidnapparna hade tappat','kände en stark lukt av %{vatska}',
                     'såg hur %{stralar} lyste upp hela himlen','hörde kidnapparna gräla om vem som hade glömt repet','såg en stor säck som sprattlade',
                     'blev själv nästan bortförd av misstag','hörde kidnapparna diskutera lösensumman','såg någon öva på att skriva ett utpressningsbrev',
                     'såg en rymdraket som %{raketattribut}','hörde en rymdraket som drevs med %{framdrivning}','såg en grupp %{soldater} stå på vakt','såg kidnapparna komma ridande på %{djur}',
                     'såg att kidnapparna hade utrustning på %{niva}','hörde kidnapparna prata om ett gömställe %{plats}','såg en bur av %{material}','hörde kidnapparna nynna på %{musik}',
                     'såg kidnapparna använda %{magi}']
  
  SAG_BROTT = ['såg någon springa från platsen','hörde glas som krossades','såg en främling gömma %{sak}','hittade en handske av %{material}','fick %{sak} i huvudet när den skyldige flydde',
               'såg en rymdraket som väntade med motorn igång','såg någon klättra ut genom ett fönster','hörde två röster gräla om hur bytet skulle delas','kände en stark lukt av %{vatska}',
               'såg fotspår som plötsligt tog slut','blev ombedd att hålla vakt utan att förstå varför','hittade en slarvigt ritad plan över alltihop',
               'såg en rymdraket som %{raketattribut}','såg en grupp %{soldater} titta åt ett annat håll','såg någon fly på %{djur}','hittade ett verktyg på %{niva}: %{sak}',
               'hörde någon prata om ett gömställe %{plats}','såg någon använda %{magi}','såg att den skyldige kunde %{mutation}','hörde någon be till %{gud}',
               'såg ett kraftigt sken av %{stralar}']
  
  SAG_OVERNATURLIGT = ['kände hur luften plötsligt blev iskall','såg alla klockor gå baklänges','hörde en röst som talade baklänges','såg skuggor röra sig åt fel håll',
                       'hörde %{musik} från ingenstans','kände lukten av svavel och %{vatska}','såg %{sak} sväva förbi','såg sin döda farmor vinka','tappade minnet i exakt elva minuter',
                       'såg en figur i svart kåpa rita symboler på marken','fick en vision av %{mytisk_plats}','blev tilltalad av %{djur} som visste allt om saken',
                       'såg sig själv stå på andra sidan vägen',
                       'såg %{monster} titta in genom fönstret','hörde någon mässa till %{gud}','såg tusentals %{insekter} bilda ett pentagram','såg %{himlakropp} blinka tre gånger',
                       'såg en grupp genomskinliga %{soldater} marschera förbi','såg %{mobel} röra sig av sig själv','såg allt av %{material} börja glöda',
                       'hamnade under några sekunder i %{tid}','fylldes plötsligt av %{kansla}','fick plötsligt PSI-kraften %{psi}','såg någon tappa kontrollen över %{magi}']
  
  # Ledtrådar som pekar ut skurken. Används bara när det finns en skurk bakom händelsen
  SAG_SKURKEN = ['såg %{skurk} på platsen strax innan','hörde någon ropa namnet %{skurk}','kände igen %{skurk} från en efterlysning','såg skuggan av %{skurktyp}',
                 'såg %{skurktyp} gå därifrån lite för lugnt','har sett %{skurk} smyga omkring där i flera dagar','fick ett visitkort av %{skurk}']
  
  # Texten 'Hon ...'
  HUR_DE_BERATTAR = ['berättar det viskande och ser sig hela tiden över axeln','gråter, men minns förvånansvärt många detaljer','berättar bara mot betalning',
                     'berättar gärna, och historien blir bättre för varje gång','svarar bara på frågor som ställs på vers','ritar det hela på en servett','talar så fort att ingen hinner med',
                     'har sålt historien till en tidning och får egentligen inte säga något','börjar från början, alltså med sin egen barndom','darrar och måste först lugnas med %{dryck}',
                     'minns det bara under hypnos','pratar hellre om %{idrott}','har skrivit ett brev om saken men inte vågat posta det','skryter och påstår sig nästan ha stoppat det hela',
                     'räknar ut sannolikheten för allt på sin räknesticka','litar inte på polisen och pratar bara med rymdhjältar','spelar upp hela händelsen med olika röster',
                     'berättar det helt utan känslor, som en väderrapport','byter ämne varje gång det börjar bli intressant',
                     'berättar det med rösten full av %{kansla}','vill ha %{sak} i utbyte mot fler detaljer','sjunger alltihop som %{musik}','är övertygad om att %{gud} ligger bakom',
                     'tror att allt beror på %{stralar}','har redan berättat allt för %{forskare}','jämför hela tiden med hur det var i %{tid}','vill bara prata på en hemlig plats %{plats}',
                     'berättar allt för %{djur} och låter andra lyssna','är rädd för %{soldater} och vill ha beskydd','menar att det bevisar att livets mening är %{mening}']
  
  DRYCKER = ['te','kaffe','varm mjölk','något starkt','hallonsaft','rymdkonjak','en kopp buljong']
  
  # Något mer om vittnet. Texten 'Hon ...'
  MER_OM_VITTNET = ['är %{relation}','har %{bioniskt}','kan %{mutation}','har PSI-kraften %{psi}','kan %{magi}','påstår också att %{hon} %{pastaende}',
                    'är till vardags bäst i trakten på %{idrott}','bär alltid med sig %{sak}','bor %{plats}','har %{djur} som sällskap','har just köpt en rymdraket som %{raketattribut}']
  
  CHANS_MER = 40 # Procents chans att det står något mer om vittnet
  
  # Alla vittnesmål till en händelse som en lista med stycken. Listan är tom om ingen såg något
  # typ är :kidnappning, :brott eller :overnaturligt. skurk är personen bakom det hela, om det finns någon
  def slumpa(typ = :brott, skurk = nil)
    return [] if rand(100) >= CHANS
    antal = self.antal
    @anvanda = [] # Vittnen till samma händelse skall inte säga samma sak
    stycken = Array.new(antal){ self.vittnesmal(typ, skurk) }
    if antal == 1
      stycken[0] = 'Det finns ett vittne. ' + stycken[0]
    else
      inledning = "Det finns #{antal == 2 ? 'två' : 'tre'} vittnen."
      # Berättelser som är helt sanna kan inte säga emot varandra
      alla_sanna = stycken.all?{|stycke| stycke.include?('Allt är sant')}
      inledning += ' Deras berättelser går inte ihop.' if !alla_sanna && rand(100) < 50
      stycken.unshift inledning
    end
    # Radbrytningen först gör att utskriften börjar på ett nytt stycke
    return stycken.map{|stycke| "\n" + stycke}
  end
  
  # Hur många vittnen, när det finns några
  def antal
    rnd = rand(100)
    return 1 if rnd < 60
    return 2 if rnd < 90
    return 3
  end
  
  # Ett helt vittnesmål. Vittnet blir en egen person i scenariot
  def vittnesmal(typ, skurk = nil)
    roll   = @scenario.upptackt.persontyp
    person = @scenario.ny_person(:yrke => roll, :is_ond => (rand(100) < 15), :ar_rymdskurk => false)
    person.attributes << {:kidnappning => 'Vittne till kidnappningen', :brott => 'Vittne till brottet', :overnaturligt => 'Vittne till något övernaturligt'}[typ]
    hon = Tabell.stor(person.han_hon)
    mer = "#{hon} #{self.fyll(MER_OM_VITTNET, person)}" if rand(100) < CHANS_MER
    return ["#{person.name} (#{roll}) #{self.hur_det_kom_sig}", mer, "#{hon} #{self.vad_de_sag(typ, skurk)}", "#{hon} #{self.hur_de_berattar}",
            self.sanningshalt(person, skurk)].compact.map{|line| self.mening(line)}.join(' ')
  end
  
  # Varför vittnet var där
  def hur_det_kom_sig
    return self.fyll(HUR_DET_KOM_SIG)
  end
  
  # Vad vittnet såg eller hörde
  def vad_de_sag(typ, skurk = nil)
    if skurk.present? && rand(100) < 40
      return self.fyll(SAG_SKURKEN, nil, skurk)
    end
    return self.fyll({:kidnappning => SAG_KIDNAPPNING, :brott => SAG_BROTT, :overnaturligt => SAG_OVERNATURLIGT}[typ])
  end
  
  # Välj en text och slå bara på de tabeller som just den texten behöver.
  # Annars skapas en massa personer, planeter och raser som aldrig nämns
  def fyll(texter, person = nil, skurk = nil)
    @anvanda ||= []
    kvar = texter - @anvanda
    text = (kvar.any? ? kvar : texter).sample
    @anvanda << text
    return text.gsub(/%\{(\w+)\}/){ self.sla_pa($1.to_sym, person, skurk) }
  end
  
  # Slå på den tabell som hör till ordet
  def sla_pa(ord, person = nil, skurk = nil)
    case ord
    when :bioniskt       then return @scenario.bioniskt.slumpa
    when :djur           then return Tabell.en(@scenario.djur.slumpa)
    when :dryck          then return DRYCKER.sample
    when :forskare       then return Tabell.en(@scenario.upptackt.vetenskapsman)
    when :framdrivning   then return @scenario.rymdraket.framdrivning(true)
    when :gud            then return @scenario.overnaturligt.gudanamn
    when :himlakropp     then return HimlaKropp.random(@scenario).to_s.sub(/ \(.*/m, '')
    when :hon            then return person.han_hon
    when :idrott         then return @scenario.idrott.slumpa(false)
    when :insekter       then return @scenario.djur.insekt(false)
    when :kansla         then return @scenario.annan_handelse.kanslor
    when :magi           then return @scenario.magi.slumpa(true)
    when :material       then return @scenario.rymdraket.material_hard
    when :mening         then return @scenario.annan_handelse.livets_mening
    when :mobel          then return @scenario.sak.mobel(false)
    when :monster        then return Tabell.en(@scenario.overnaturligt.monstertyp.sub(/ \(.*/m, ''))
    when :musik          then return @scenario.musik.slumpa
    when :mutation       then return @scenario.mutation.mutera
    when :mytisk_plats   then return @scenario.plats.mytisk_plats
    when :niva           then return @scenario.plats.niva
    when :pastaende      then return @scenario.annan_handelse.pastaende_text
    when :plats          then return @scenario.plats.var_utomhus
    when :psi            then return "'#{@scenario.psi.slumpa}'"
    when :raketattribut  then return @scenario.rymdraket.attribut
    when :relation       then return person.relation
    when :sak            then return @scenario.sak.verktyg(false)
    when :skurk          then return skurk.name
    when :skurktyp       then return self.skurktyp(skurk)
    when :soldater       then return @scenario.soldater.slumpa
    when :stralar        then return @scenario.stralar.slumpa
    when :tid            then return @scenario.annan_handelse.tidshopp
    when :vatska         then return @scenario.rymdraket.material_floating
    end
  end
  
  # Hur skurken såg ut på håll: 'en android', 'en kockrobot', 'en varelse av rasen Bagls'
  def skurktyp(skurk)
    return "en varelse av rasen #{skurk.ras.name}" if skurk.ras.present?
    return Tabell.en(skurk.typ_text.sub(/\Arobot - (.)/){ $1.downcase })
  end
  
  # Hur vittnet berättar
  def hur_de_berattar
    return self.fyll(HUR_DE_BERATTAR)
  end
  
  # Hur mycket som är sant. Det här är till för GO och inte något som vittnet själv säger
  def sanningshalt(person, skurk = nil)
    rnd = rand(100)
    hon = person.han_hon
    return 'Allt är sant'                                                             if rnd < 34
    return "Det mesta är sant, men #{hon} minns fel på en viktig detalj"              if rnd < 45
    return "Det är sant, men kraftigt överdrivet"                                     if rnd < 54
    return "Det är en lögn för att skydda #{@scenario.random_person(nil, person.name).name}" if rnd < 61
    return "Det är lögn, för #{hon} är mutad av #{skurk.present? ? skurk.name : 'någon okänd'}" if rnd < 68
    return "Det är sant, men #{hon} är hotad till livet och håller inne med det viktigaste" if rnd < 76
    return "Det är sant, men #{hon} var själv inblandad och försöker dölja det"       if rnd < 82
    return "Inget av det har hänt, för #{hon} drömde alltihop"                        if rnd < 86
    return "Det är lögn, för #{hon} är besatt av #{self.sla_pa(:monster)}"               if rnd < 90
    return "Det är sant, men #{hon} döljer ett eget brott: #{@scenario.brott.brottstyp(true).first}" if rnd < 95
    return "Det är sant, men ingen tror på det"
  end
end
