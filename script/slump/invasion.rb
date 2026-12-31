# Tabell 2 - Invasion
class Invasion < Tabell
  # Tabell 2 - Invasion
  def slumpa
    lines = ["#{self.invasionsstyrka} invaderar", "Platsen är #{@scenario.plats.slumpa}"]
    lines << "De kommer i #{@scenario.rymdraket.slumpa}" if rand(100) < 50
    return lines.map{|line| self.mening(line)}
  end
  
  # Tabell 2 - Invasion. Bara de som invaderar
  def invasionsstyrka
    rnd = rand(100)
    return 'Galactic Overlord'                                                               if rnd < 2
    return "hyperintelligenta varelser från forntiden av rasen #{@scenario.random_ras(nil, false).name}" if rnd < 4
    return 'flygande tefat'                                                                  if rnd < 6
    return "infiltrerande #{@scenario.random_ras(nil, false).name}, som just har upptäckts," if rnd < 8
    return "en armé av #{@scenario.random_ras(nil, false).name}"                             if rnd < 10
    return "den ensamma skurken #{@scenario.skurk.slumpa.name}"                              if rnd < 12
    return "#{Bem.livsaskadning(@scenario, false)} rymdgräshoppor"                           if rnd < 14
    return 'maskiner i rymdraketer'                                                          if rnd < 16
    return "#{Bem.livsaskadning(@scenario, false)} byråkrater"                               if rnd < 18
    return 'ett multistellärt bolag'                                                         if rnd < 20
    return 'slavhandlare i skabbiga rymdraketer'                                             if rnd < 22
    return "en fientlig nation (#{@scenario.plats.land})"                                    if rnd < 24
    return "turister från planeten #{@scenario.random_planet.name}"                          if rnd < 26
    return "ett fientligt imperium (#{@scenario.plats.land})"                                if rnd < 28
    return "#{Bem.livsaskadning(@scenario, false)} religiösa fanatiker"                      if rnd < 30
    return "den överbefolkade rasen #{@scenario.random_ras(nil, false).name}"                if rnd < 32
    return "hungriga och främmande #{@scenario.djur.slumpa(false)}"                          if rnd < 34
    return "förrymda fångar i stulna rymdraketer, ledda av #{@scenario.skurk.slumpa.name},"  if rnd < 36
    return 'undanträngda urinnevånare'                                                       if rnd < 38
    return "magiker med #{@scenario.magi.slumpa(true)}"                                      if rnd < 40
    return 'växtvarelser som odlar nya människor som pumpor'                                 if rnd < 42
    return "zombier styrda av #{@scenario.skurk.slumpa.name}"                                if rnd < 44
    return "#{Bem.livsaskadning(@scenario, false)} mutanter som kan #{@scenario.mutation.mutera}" if rnd < 46
    return "#{Bem.livsaskadning(@scenario, false)} kvinnor i fantastiska rymdskepp"          if rnd < 48
    return "planeten #{@scenario.random_planet.name}"                                        if rnd < 50
    return "en förtryckt minoritet från planeten #{@scenario.random_planet.name}"            if rnd < 52
    return "idrottsfanatiker (#{@scenario.idrott.slumpa}) i grälla rymdskepp"                if rnd < 54
    return 'bombkastare'                                                                     if rnd < 56
    return "vilseledda #{@scenario.random_ras(nil, false).name}, styrda av rymdskurken #{@scenario.rymdskurk.slumpa.name}," if rnd < 58
    return "drogomtöcknade ekobrottslingar i frätande, dolda raketer, ledda av #{@scenario.skurk.slumpa.name}," if rnd < 60
    return "djurvarelser (#{@scenario.djur.mamalian(false)})"                                if rnd < 62
    return "nationalister från #{@scenario.plats.land} i fina rymdraketer"                   if rnd < 64
    return 'Rymdilluminati'                                                                  if rnd < 66
    return "en #{@scenario.offer.ledare} med sitt personliga livgarde"                       if rnd < 68
    return "skuggor ur det förflutna (#{@scenario.plats.historie_niva}-nivå)"                if rnd < 70
    return 'onda kopior av gruppen'                                                          if rnd < 72
    return "lönnmördare utsända av den listiga brottslingen #{@scenario.skurk.slumpa.name}"  if rnd < 74
    return "tidsresenärer från #{@scenario.plats.historie_niva}-nivå"                        if rnd < 76
    return 'anarkister i svarta rymdraketer'                                                 if rnd < 78
    return "sinneslösa marknadsförare som säljer #{@scenario.sak.slumpa(false)}"             if rnd < 80
    return "en #{Bem.livsaskadning(@scenario)} korstågsarmé av typen #{@scenario.krig.parttyp}, utrustad med #{@scenario.krig.krigsmateriel}," if rnd < 82
    return "#{rand(10)+1} övernaturliga varelser (#{@scenario.overnaturligt.monstertyp}) i en helt otrolig rymdraket" if rnd < 84
    return "#{rand(6)+1} olika övernaturliga varelser från magidimensionen, bland annat #{@scenario.overnaturligt.monstertyp}," if rnd < 86
    return "#{rand(20)+1} övernaturliga varelser (#{@scenario.overnaturligt.monstertyp}) som kräver sin rätt att existera" if rnd < 88
    return "#{Bem.livsaskadning(@scenario, false)} jätteinsekter (#{@scenario.djur.insekt(false)}) i många exakt lika rymdraketer" if rnd < 90
    return "en PSI-kunnig ras som kan #{@scenario.psi.flera(rand(2)+1)}"                     if rnd < 92
    return "en armé från #{@scenario.plats.mystiskt_land}, utrustad med #{@scenario.krig.krigsmateriel}," if rnd < 94
    return "folk från planeten #{@scenario.random_planet.name}, som behöver göra sig av med sitt sopberg," if rnd < 96
    return "människojägare av rasen #{@scenario.random_ras(nil, false).name}"                if rnd < 98
    return "människor från planeten #{@scenario.random_planet.name}, som har blivit kannibaler,"
  end
end
