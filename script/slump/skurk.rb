# Tabell 11 - Slumpskurk
class Skurk < Tabell
  # Tabell 11 - Slumpskurk. Styrkan (tabell 11.3) sätts i Person
  def slumpa(options=Hash.new)
    skurk = {:is_ond => true, :ar_rymdskurk => false, :tillhall => self.tillhall}.merge(self.skurktyp)
    return @scenario.ny_person(skurk.merge(options || Hash.new))
  end
  
  # Tabell 11.1 - Skurktyp. Returnerar inställningar till ny_person
  def skurktyp
    rnd = rand(100)
    return {:yrke => "varelse av den okända rasen #{@scenario.random_ras(nil, false).name}"} if rnd < 2
    return {:yrke => 'släkting till någon i gruppen', :har_relation => true, :onda_egenskaper => rand(2)+1} if rnd < 4
    return {:yrke => "ledare för en invasionsflotta från #{@scenario.plats.land_el_planet}"}                                        if rnd < 6
    return {:yrke => "ond #{@scenario.upptackt.vetenskapsman}", :skp_bonus => 10}            if rnd < 8
    return {:yrke => "ond härskare (#{@scenario.offer.ledare}) #{@scenario.plats.i(@scenario.plats.land_el_planet)}"} if rnd < 10
    return {:yrke => "mutant som kan #{@scenario.mutation.slumpa}", :skp_bonus => 6, :onda_egenskaper => rand(2)+2} if rnd < 12
    return {:yrke => "galen #{Person::ROBOTAR.sample}robot", :typ => %w(robot android).sample, :skp_bonus => 6} if rnd < 14
    return {:yrke => "ledare för ungdomsligister som är #{@scenario.krig.nagra_ar}"}         if rnd < 16
    return {:yrke => 'korrumperad byråkrat', :onda_egenskaper => rand(3)+2}                  if rnd < 18
    return {:yrke => 'barbar', :onda_egenskaper => rand(3)+2}                                if rnd < 20
    return {:yrke => 'mångdimensionell varelse', :skp_bonus => 20}                           if rnd < 22
    return {:yrke => 'gangster', :onda_egenskaper => rand(2)+2}                              if rnd < 24
    return {:yrke => 'stålråtta', :skp_bonus => 20}                                          if rnd < 26
    return {:yrke => 'ond magiker', :ar_magiker => true, :onda_egenskaper => rand(3)+1}      if rnd < 28
    return {:yrke => 'omänniska', :onda_egenskaper => rand(2)+2}                             if rnd < 30
    return {:yrke => "ond och intelligent varelse (#{@scenario.djur.slumpa(true)})", :onda_egenskaper => rand(2)+1} if rnd < 32
    return {:yrke => "bortglömd sak som vaknat till liv (#{@scenario.sak.slumpa(false)})", :onda_egenskaper => rand(2)+1} if rnd < 34
    return {:yrke => "någon som kom genom ett tidshål från en tid på #{@scenario.plats.niva}"} if rnd < 36
    return {:yrke => "övernaturlig varelse (#{@scenario.overnaturligt.monstertyp})"}         if rnd < 38
    return {:yrke => 'besatt medlem av gruppen'}                                             if rnd < 40
    return {:yrke => 'ond handelsman'}                                                       if rnd < 42
    return {:yrke => "befälhavare för #{@scenario.soldater.slumpa} som är #{@scenario.krig.nagra_ar}"} if rnd < 44
    return {:yrke => "#{%w(ond existentialistisk).sample} filosof", :skp_bonus => 20}                if rnd < 46
    return {:yrke => "religiös fanatiker som dyrkar #{@scenario.overnaturligt.gudanamn}"}    if rnd < 48
    return {:yrke => "ond musiker (#{@scenario.musik.slumpa})", :onda_egenskaper => rand(2)+1} if rnd < 50
    return {:yrke => 'psykopatisk mördare', :skp_bonus => 8, :onda_egenskaper => rand(4)+2}  if rnd < 52
    return {:yrke => 'kapten på en hämndgirig levande rymdraket'}                            if rnd < 54
    return {:yrke => "hyrd mördare åt skurken #{self.slumpa.name}"}                          if rnd < 56
    return {:yrke => 'någon som vill ge igen'}                                               if rnd < 58
    return {:yrke => "ond rådgivare till rymdskurken #{@scenario.rymdskurk.slumpa.name}", :skp_bonus => 20, :onda_egenskaper => rand(4)+2} if rnd < 60
    return {:yrke => "smugglare av #{@scenario.sak.slumpa(false)}"}                          if rnd < 62
    return {:yrke => "vapensmugglare (#{@scenario.krig.krigsmateriel})"}                     if rnd < 64
    return {:yrke => 'ond ekonom', :onda_egenskaper => rand(4)+2}                            if rnd < 66
    return {:yrke => "galen #{@scenario.upptackt.vetenskapsman}"}                            if rnd < 68
    return {:yrke => "ond andreman till skurken #{self.slumpa.name}"}                        if rnd < 70
    return {:yrke => 'rövare'}                                                               if rnd < 72
    return {:yrke => "nationalistterrorist från #{@scenario.plats.land}"}                    if rnd < 74
    return {:yrke => "fanatisk #{@scenario.upptackt.vetenskapsman}"}                         if rnd < 76
    return {:yrke => "#{@scenario.upptackt.persontyp}, hypnotiserad av #{self.slumpa.name}"} if rnd < 78
    return {:yrke => "sinnesförvirrad #{@scenario.offer.ledare} #{@scenario.plats.i(@scenario.plats.land_el_planet)}"} if rnd < 80
    return {:yrke => Tabell.med_adjektiv('besatt', @scenario.upptackt.persontyp)}                               if rnd < 82
    return {:yrke => "#{@scenario.upptackt.persontyp}, utpressad av #{self.slumpa.name}"}    if rnd < 84
    return {:yrke => "ond tidsresenär från en tid på #{@scenario.plats.niva}", :onda_egenskaper => rand(2)+2} if rnd < 86
    return {:yrke => "övernaturlig kleptoman (#{@scenario.overnaturligt.monstertyp})"}       if rnd < 88
    return {:yrke => "kleptoman (#{@scenario.upptackt.persontyp})"}                          if rnd < 90
    return {:yrke => "voyeur (#{@scenario.upptackt.persontyp})"}                             if rnd < 92
    return {:yrke => "maktgalen övernaturlig varelse (#{@scenario.overnaturligt.monstertyp})", :skp_bonus => 5} if rnd < 94
    return {:yrke => "maktgalen PSI-mästare som kan #{@scenario.psi.flera(rand(4)+rand(4)+2)}", :skp_bonus => 6} if rnd < 96
    return {:yrke => "#{@scenario.upptackt.persontyp} som blivit galen av sina PSI-egenskaper (#{@scenario.psi.flera(rand(3)+1)})"} if rnd < 98
    return {:yrke => "revoltör från #{@scenario.plats.land}"}
  end
  
  # Tabell 11.2 - Tillhåll
  def tillhall
    rnd = rand(100)
    return "en källarhåla i #{RandomName.stad}"                                                             if rnd < 5
    return "en grotta i ett ensligt bergmassiv #{@scenario.plats.i(@scenario.plats.land)}"              if rnd < 10
    return "kloakerna i närheten av #{@scenario.plats.slumpa}"                         if rnd < 14
    return "ett lyxigt högkvarter: #{@scenario.rymdskurk.hogkvarter}"                  if rnd < 17
    return "ett förfallet industrikomplex #{@scenario.plats.i(@scenario.plats.land_el_planet)}"         if rnd < 22
    return "en förfallen plats: #{@scenario.plats.slumpa}"                             if rnd < 27
    return "ett träskjul i en skog #{@scenario.plats.var_utomhus}"                                                    if rnd < 29
    return "en vanskött villa i ett vanligt bostadsområde #{@scenario.plats.i(@scenario.plats.land)}"   if rnd < 34
    return "en rymdhangar i närheten av #{HimlaKropp.random(@scenario)}"               if rnd < 37
    return "ett pampigt kontorshus i #{RandomName.stad}, som tillhör ett multistellärt handelsbolag"         if rnd < 41
    return "en infiltrerad regeringsbyggnad #{@scenario.plats.i(@scenario.plats.land)}"                 if rnd < 45
    return "bakom en portabel dimensionsport som just nu står #{@scenario.plats.var}"                                          if rnd < 48
    return "ett kringresande teatersällskap som just nu uppträder i #{RandomName.stad}"                                           if rnd < 52
    return "ett fängelse #{@scenario.plats.var}"                                                              if rnd < 55
    return "en håla i en skog #{@scenario.plats.var_utomhus}"                                                         if rnd < 59
    return "tunnelbanan i #{RandomName.stad}"                                                if rnd < 62
    return "källaren till ett tempel #{@scenario.plats.var}"                                                  if rnd < 66
    return "ett korrumperat universitet i #{RandomName.stad}"                                               if rnd < 69
    return "under en sjö #{@scenario.plats.var_utomhus}"                                                              if rnd < 73
    return "tillsammans med den ökända rymdskurken #{@scenario.rymdskurk.slumpa.name}" if rnd < 76
    return "en lagerlokal i #{RandomName.stad}"                                                             if rnd < 80
    return "ett laboratorium #{@scenario.plats.var}"                                                          if rnd < 84
    return "ett förråd med #{@scenario.krig.krigsmateriel} #{@scenario.plats.var}"                            if rnd < 87
    return "en port i #{RandomName.stad} som leder till #{@scenario.plats.mystiskt_land}"                             if rnd < 89
    return "väl dolt på en mytisk plats (#{@scenario.plats.mytisk_plats})"             if rnd < 91
    return "under en kyrkogård i #{RandomName.stad}"                                                        if rnd < 93
    return "ett museum i #{RandomName.stad}"                                                                if rnd < 95
    return "tillsammans med den korrumperade regeringen #{@scenario.plats.i(@scenario.plats.land)}"                                   if rnd < 97
    return "en flott takvåning med utsikt över #{RandomName.stad}"
  end
end
