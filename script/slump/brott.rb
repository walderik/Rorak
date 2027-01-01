# Tabell 6 - Brott
class Brott < Berattelse
  CHANS_MISSTANKTA = 60 # Procents chans att det finns två misstänkta
  
  # Hur gruppen får höra talas om brottet
  LARM = ['Telefonen ringer mitt i natten. Det är polisen %{var}, och rösten i luren darrar: "%{Brott}"','Polisen har gett upp och ber gruppen om hjälp. I rapporten står det bara: "%{Brott}"',
          'Någon har skjutit in en lapp under gruppens dörr. Där står det: "%{Brott}"','Tidningspojkarna ropar ut nyheten i varje gathörn: "%{Brott}"',
          'Radion avbryter ett program med %{musik} för ett extra meddelande: "%{Brott}"','%{Personen} står genomblöt utanför gruppens dörr och viskar: "%{Brott}"',
          'Det började %{tid_sedan}. I dag vet alla vad det gäller: "%{Brott}"']
  
  BROTTSPLATSER = ['Mitt på golvet ligger %{sak}, och den hör inte hemma där','Allt är täckt av ett tunt lager %{material}','Alla klockor på platsen har stannat på samma klockslag',
                   'Det luktar svagt av %{vatska}','Någon har ritat %{djur} på väggen med krita','En %{robot}robot har städat undan alla fingeravtryck, och den är stolt över det',
                   'Grammofonen på platsen spelar %{musik} om och om igen','I askkoppen ligger en halvrökt cigarr med guldrand','Fotspåren på platsen kommer från %{djur}, men de går bara på två ben',
                   'Fönstret är krossat inifrån']
  
  POLISENS_TEORIER = ['Polisen tror att det var %{flera_djur}','Polisen har gripit %{nagon}, som var på en helt annan planet när det hände','Polisen har avslutat utredningen och gått på lunch',
                      'Polisen anser att offret får skylla sig självt','Polisen har bara en enda ledtråd, och den har de tappat bort','Polisens hund fick upp ett spår, men det ledde till en korvkiosk']
  
  # Texten 'Kalle Svensson (kock) ...'
  MISSTANKTA = ['saknar alibi och svettas ymnigt','hade %{sak} gömd under rocken','försökte lämna planeten samma kväll, utklädd till %{nagon}','har hatat offret ända sedan en match i %{idrott}',
                'erkänner allt, även sådant som aldrig har hänt','har plötsligt blivit mycket rik','säger att %{personhon} %{syssla} hela kvällen, men ingen kan bekräfta det',
                'vägrar att svara på frågor utan %{djur} i rummet','har fläckar av %{vatska} på kläderna','är misstänkt trevlig mot alla']
  
  # Sanningen om de två misstänkta, så att spelledaren vet. %{sidobrott} blir en egen sidohändelse
  SANNINGAR = ['Båda är oskyldiga, men den första såg vem som gjorde det och vågar inte säga något','Den första är oskyldig. Den andra arbetar för skurken','Den andra är oskyldig. Den första är utpressad av skurken',
               'Båda är oskyldiga till det här, men har begått ett helt annat brott tillsammans: %{sidobrott}. Det finns med som en sidohändelse under Dessutom','Båda arbetar för skurken, men vet inte om varandra']
  
  # Varför skurken gör det. Texten 'Hon ...'
  MOTIV = ['behöver pengar till %{sak}','gör det för konstens skull och blir sårad om ingen förstår','vill överträffa en annan skurk','har blivit lovad en egen planet som betalning',
           'vill hämnas på offret för något som hände i skolan','gör det för att imponera på %{nagon}','tänker lägga skulden på gruppen','är styrd av %{gud}, som viskar i %{skurkhons} öra om nätterna',
           'behöver delar till ett vapen som skjuter %{stralar}','har tråkigt']
  
  # Vad som händer om ingen gör något
  NASTA_BROTT = ['Nästa brott är redan planerat. Det sker %{frist}','%{Frist} är alla spår borta','%{Frist} lämnar skurken planeten för gott i en rymdraket som %{raketattribut}',
                 'Det här var bara en övning. Det riktiga brottet sker %{frist}, och då drabbas hela %{land}','%{Frist} döms en oskyldig för brottet, och straffet är livstid bland %{flera_djur}']
  
  KRANGEL = ['Offret ljuger om vad som egentligen hände','Brottet är iscensatt för att få ut pengar på en försäkring','Polisens rådgivare, %{personen}, är köpt och saboterar utredningen',
             'Det viktigaste beviset har blivit uppätet av %{djur}','Någon har lagt ut falska spår som pekar på gruppen','Den som anmälde brottet finns inte på riktigt',
             'Brottet har inte begåtts än, men alla bevis finns redan','Offret har flyttat in hos skurken och trivs utmärkt',
             'Det finns två likadana brottsplatser, och bara den ena är äkta','Alla i trakten var med på det, och de har kommit överens om vad de skall säga',
             'Ett erkännande har redan kommit in, skrivet av %{personen}, som dog för %{antal} år sedan','Någon har städat brottsplatsen, av ren artighet',
             'Brottet är en kopia av ett berömt brott i en roman, och det sista kapitlet är inte utgivet',
             'Det som alla letar efter ligger i gruppens egen rymdraket','Den som löser brottet blir enligt traditionen nästa offer']
  
  # Tabell 6 - Brott
  def slumpa
    typ, har_skurk = self.brottstyp
    lines = ["Ett brott har begåtts: #{typ}", "Offret är #{@scenario.offer.offer_tabell}"]
    skurk = @scenario.skurk.slumpa if har_skurk
    lines << "Bakom brottet ligger skurken #{skurk.name}" if har_skurk
    return lines.map{|line| self.mening(line)} + @scenario.vittne.slumpa(:brott, skurk)
  end
  
  # Brottet som huvuduppgift, berättat som en historia
  def berattelse
    typ, har_skurk = self.brottstyp
    self.ny_berattelse(har_skurk ? @scenario.skurk.slumpa : nil)
    @ord[:brott]     = typ
    offer = "Offret är #{@scenario.offer.offer_tabell}"
    return self.historia([self.stycke([LARM.sample, offer]), self.stycke(['Brottsplatsen är %{plats}', BROTTSPLATSER.sample, POLISENS_TEORIER.sample]),
                          self.misstankta, self.de_skyldiga, self.komplikation(KRANGEL)]) + @scenario.vittne.slumpa(:brott, @skurk)
  end
  
  # Två misstänkta och sanningen om dem. Finns bara när det är en skurk bakom brottet
  def misstankta
    return nil if @skurk.nil? || rand(100) >= CHANS_MISSTANKTA
    @misstankta = []
    texter = MISSTANKTA.sample(2).map do |text|
      @misstankta << self.ny_inblandad('Misstänkt för brottet')
      "#{self.namn_och_yrke(@misstankta.last)} #{self.fyll(text)}"
    end
    return self.stycke(['Det finns två misstänkta'] + texter + [SANNINGAR.sample])
  end
  
  # Luckan som bara finns här
  def detalj(lucka)
    return @scenario.sidobrott.planera(@misstankta, @skurk, @ord[:brott]) if lucka == :sidobrott
    return super(lucka)
  end
  
  # Vem som ligger bakom, varför och vad som händer sedan
  def de_skyldiga
    return self.stycke(['De skyldiga har gömt sig %{var}', 'Stället vaktas av ' + VAKTER.sample]) if @skurk.nil?
    return self.stycke([self.skurken, '%{Skurkhon} ' + MOTIV.sample] + self.tillhallet + [NASTA_BROTT.sample])
  end
  
  # Bara själva brottet som text
  def text(enkel = false)
    return self.brottstyp(enkel).first
  end
  
  # Tabell 6 - Brott. Returnerar brottet och om det ska finnas en skurk bakom det
  def brottstyp(enkel = false)
    rnd = rand(enkel ? 99 : 100)
    return 'stöld av uran', true                                                           if rnd < 3
    return "någon försöker förinta #{self.annat_mal}", true                                if rnd < 6
    return "stöld av #{@scenario.sak.slumpa(false)}", true                                 if rnd < 8
    return "någon bygger vapen som skjuter #{@scenario.stralar.slumpa}", true                              if rnd < 10
    return 'en massmördare är lös', true                                                   if rnd < 13
    return 'intellekttjuvar tar över folks hjärnor', true                                  if rnd < 15
    return 'tankekontroll', true                                                           if rnd < 17
    return 'mattjuvar', true                                                               if rnd < 20
    return "skuggvarelser från en annan dimension på #{@scenario.plats.niva} äter upp allt uran", false if rnd < 22
    return "allt möjligt, till exempel #{@scenario.sak.slumpa(false)}, stjäls och ersätts med hologramkopior", true if rnd < 25
    return 'gruppens viktigaste utrustning stjäls', true                                   if rnd < 28
    return "en tidsresenär från en tid på #{@scenario.plats.niva} gör olagliga tidsförändringar", true if rnd < 31
    return 'någon förbjuder lagar', true                                                   if rnd < 33
    return "den tjuvaktiga befolkningen på planeten #{@scenario.random_planet.name} stjäl av varandra", true if rnd < 35
    return "kleptomaniska #{@scenario.djur.slumpa(false)} härjar", true                    if rnd < 38
    return "#{@scenario.random_ras(nil, false).name} stjäl regalier", false                if rnd < 40
    return "#{@scenario.random_ras(nil, false).name} stjäl hemliga planer", false          if rnd < 43
    return "tjuvaktiga försäljare stjäl en prototyp av #{@scenario.sak.slumpa(false)}", true if rnd < 46
    return 'konststöld', true                                                              if rnd < 49
    return 'mord i ett låst rum', true                                                     if rnd < 52
    return "vapensmuggling (#{@scenario.krig.krigsmateriel})", true                        if rnd < 55
    return "djurstympning av #{@scenario.djur.slumpa(false)}", true                        if rnd < 57
    return "lurendrejeri kring en upptäckt (#{@scenario.upptackt.text})", true              if rnd < 60
    return 'slavhandel', true                                                              if rnd < 63
    return "en hänsynslös marknadsföringskampanj för #{@scenario.sak.slumpa(false)}", true if rnd < 65
    return 'en falsk religiös ledare lurar folk', true                                     if rnd < 68
    return 'försäljning av ”försäkringar”', true                                           if rnd < 71
    return "hot om brott: #{self.text}", true                                              if rnd < 74
    return 'konstförfalskning', true                                                       if rnd < 77
    return "en #{@scenario.upptackt.vetenskapsman} fuskar till sig forskningsbidrag", true if rnd < 79
    return 'en tidstjuv härjar', true                                                      if rnd < 81
    return 'en helig klenod är försvunnen', true                                           if rnd < 83
    return "någon bygger ett ont monster (#{@scenario.overnaturligt.monstertyp})", true    if rnd < 85
    return "smuggling av #{@scenario.sak.slumpa(false)}", true                             if rnd < 87
    return "en övernaturlig varelse (#{@scenario.overnaturligt.monstertyp}) används för att stjäla ett magiskt föremål", true if rnd < 89
    return "hot om invasion från #{@scenario.invasion.invasionsstyrka.chomp(',')}", true   if rnd < 91
    return "illegal användning av PSI-egenskapen '#{@scenario.psi.slumpa}'", true          if rnd < 93
    return 'inbrott i ett bankfack', true                                                  if rnd < 95
    return "någon bygger en felaktig strålsändare för #{@scenario.stralar.slumpa}", true   if rnd < 97
    return 'lönnmord', true                                                                if rnd < 98
    return 'förberedelser för en statskupp', true                                          if rnd < 99
    # 1D6+2 olika brott av samma brottsling
    return Tabell.lista(Array.new(rand(6)+3){ self.text(true) }.uniq), true
  end
  
  # Tabell 6.1 - Vad åker dit?
  # bara_platser = true hoppar över det som inte går att vara på, som en ras eller hela universum
  def annat_mal(bara_platser = false)
    rnd = bara_platser ? rand(75)+25 : rand(100)
    return 'hela universum'                                          if rnd < 5
    return "hela galaxen runt planeten #{@scenario.random_planet.name}"     if rnd < 10
    return "hela solsystemet runt planeten #{@scenario.random_planet.name}" if rnd < 15
    return "den närbelägna planeten #{@scenario.random_planet.name}" if rnd < 20
    if rnd < 25
      ras = @scenario.random_ras(nil, false)
      ras.attributes << 'Utrotningshotade'
      return "den utrotningshotade rasen #{ras.name}"
    end
    return "ett kulturellt centrum på #{@scenario.plats.niva} #{@scenario.plats.var}" if rnd < 30
    return "ett universitet på #{@scenario.plats.niva} #{@scenario.plats.var}"        if rnd < 35
    return "staden #{RandomName.stad} (#{Bem.livsaskadning(@scenario)}, på #{@scenario.plats.niva})" if rnd < 40
    return HimlaKropp.random(@scenario)                                      if rnd < 45
    return "en liten stad #{@scenario.plats.i(@scenario.plats.land)}"            if rnd < 50
    return @scenario.plats.slumpa
  end
end
