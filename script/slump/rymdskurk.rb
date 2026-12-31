# Tabell 12 - Rymdskurk
class Rymdskurk < Tabell
  # Tabell 12 - Rymdskurk. Styrkan (tabell 12.3) sätts i Person
  def slumpa(options=Hash.new)
    skurk = {:is_ond => true, :tillhall => self.hogkvarter}.merge(self.rymdskurktyp).merge({:ar_rymdskurk => true})
    return @scenario.ny_person(skurk.merge(options || Hash.new))
  end
  
  # Tabell 12.1 - Rymdskurksyrke. Returnerar inställningar till ny_person
  def rymdskurktyp
    rnd = rand(100)
    return {:yrke => "ond och galen #{@scenario.upptackt.vetenskapsman}", :skp_bonus => 20} if rnd < 8
    return {:yrke => "ond och sadistisk härskare (#{@scenario.offer.ledare}) #{@scenario.plats.i(@scenario.plats.land_el_planet)}", :skp_bonus => 10} if rnd < 16
    return {:yrke => 'barbar'}                                                              if rnd < 22
    return {:yrke => 'gangster'}                                                            if rnd < 28
    return {:yrke => 'svart magimästare', :ar_magiker => true, :skp_bonus => 20}            if rnd < 36
    return {:yrke => 'ond omänniska'}                                                       if rnd < 42
    return {:yrke => 'ond växt'}                                                            if rnd < 47
    return {:yrke => "ond insekt (#{@scenario.djur.insekt(true)})"}                         if rnd < 55
    return @scenario.skurk.skurktyp.tap{|typ| typ[:yrke] += ' som kommit upp sig'}          if rnd < 63
    return {:yrke => "ond gud (#{@scenario.overnaturligt.gudanamn})", :skp_bonus => 40}     if rnd < 71
    return {:yrke => 'Galactic Overlord', :skp_bonus => 200}                                if rnd < 78
    return {:yrke => 'rymdpirat'}                                                           if rnd < 84
    return {:yrke => "interplanetarisk maktgalen härskare (#{@scenario.offer.ledare})", :skp_bonus => 30} if rnd < 92
    return {:yrke => "ond och maktgalen PSI-mästare som kan #{@scenario.psi.flera(rand(4)+rand(4)+2)}", :skp_bonus => 20}
  end
  
  # Tabell 12.2 - Högkvarter
  def hogkvarter
    rnd = rand(100)
    return "ett upputsat gammalt tillhåll: #{@scenario.skurk.tillhall}"                     if rnd < 4
    return "ett ställe som folk tror att det spökar på: #{@scenario.plats.slumpa}"          if rnd < 7
    return @scenario.plats.mystiskt_land                                                    if rnd < 13
    return 'ett palats i landet Nod, öster om Eden'                                         if rnd < 14
    return "som mäktig härskare i ett magiskt land (#{@scenario.plats.mystiskt_land})"      if rnd < 16
    return "svårtillgängliga bergstrakter #{@scenario.plats.i(@scenario.plats.land_el_planet)}"              if rnd < 21
    return "ett flyttbart, halvstabilt levande moln över #{@scenario.plats.land_el_planet}" if rnd < 24
    return "gömt i historien på #{@scenario.plats.niva}"                      if rnd < 30
    return "en underjordisk bunker #{@scenario.plats.i(@scenario.plats.land_el_planet)}"                     if rnd < 38
    return "ett isberg #{@scenario.plats.i(@scenario.plats.land_el_planet)} som skyddas av en mäktig armé av #{@scenario.soldater.slumpa}" if rnd < 41
    return "dolt av PSI-sköldar på en annan plats: #{@scenario.plats.slumpa}"               if rnd < 49
    return "mitten av en gigantisk elektronhjärna på planeten #{@scenario.random_planet.name}" if rnd < 51
    return 'en rymdraket som flyger på Jordens nattsida'                                    if rnd < 57
    return "ett palats på en mytisk plats (#{@scenario.plats.mytisk_plats})"                if rnd < 59
    return "en svart labyrint i ett svart hål nära planeten #{@scenario.random_planet.name}"                                              if rnd < 61
    return "en stor filminspelning #{@scenario.plats.i(@scenario.plats.land_el_planet)}, förklädd till galen #{@scenario.upptackt.vetenskapsman}" if rnd < 62
    return "nedborrat i #{HimlaKropp.random(@scenario)}"                                    if rnd < 68
    return "mitten av stjärnan som planeten #{@scenario.random_planet.name} kretsar kring"                                                           if rnd < 70
    return "ett svart slott på planeten #{@scenario.random_planet.name}"                    if rnd < 77
    return "källaren hos en marionetthärskare på planeten #{@scenario.random_planet.name}"  if rnd < 83
    return "under ett hav #{@scenario.plats.i(@scenario.plats.land_el_planet)}"                              if rnd < 87
    return "en stor, svartmålad och tungt beväpnad rymdraket vid #{@scenario.plats.land_el_planet}" if rnd < 91
    return "ett flygande palats av #{@scenario.rymdraket.material_hard} ovanför #{@scenario.plats.slumpa}" if rnd < 96
    return "ett mångkilometerstort slott på den mörka sidan av planeten #{@scenario.random_planet.name}" if rnd < 98
    return "ett ställe med en himla massa lönndörrar: #{self.hogkvarter}"
  end
end
