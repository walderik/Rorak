# Tabell 6 - Brott
class Brott < Tabell
  # Tabell 6 - Brott
  def slumpa
    typ, har_skurk = self.brottstyp
    lines = ["Ett brott har begåtts: #{typ}", "Offret är #{@scenario.offer.offer_tabell}"]
    skurk = @scenario.skurk.slumpa if har_skurk
    lines << "Bakom brottet ligger skurken #{skurk.name}" if har_skurk
    return lines.map{|line| self.mening(line)} + @scenario.vittne.slumpa(:brott, skurk)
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
    return "lurendrejeri kring en upptäckt: #{@scenario.upptackt.text}", true              if rnd < 60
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
    return Array.new(rand(6)+3){ self.text(true) }.uniq.join(' och '), true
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
