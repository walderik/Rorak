# Tabell 19 - Soldater
class Soldater < Tabell
  # Tabell 19 - Soldattyper (i plural)
  def slumpa
    rnd = rand(100)
    return "legoknektar på #{@scenario.plats.historie_niva}-nivå" if rnd < 8
    return 'soldater'                                             if rnd < 15
    return "spioner från #{@scenario.plats.land}"                 if rnd < 23
    return 'skattmasar'                                           if rnd < 31
    return 'prisjägare'                                           if rnd < 39
    return 'adelsmän'                                             if rnd < 46
    if rnd < 55
      askadning = Bem.livsaskadning(@scenario, false)
      return "prästkrigare som dyrkar #{@scenario.overnaturligt.ond_gud}"     if askadning == 'onda'
      return "#{askadning} prästkrigare"
    end
    return "flottister från #{self.flotta}"                if rnd < 64
    if rnd < 69
      psi = Array.new(rand(3)+2){ @scenario.psi.slumpa }.uniq
      return "PSI-soldater som kan #{psi.join(' och ')}"
    end
    return "magikerkrigare med #{@scenario.magi.slumpa(true)}"     if rnd < 77
    return 'battlebotjockeys'                                      if rnd < 84
    return "soldater som rider på #{@scenario.djur.slumpa(false)}" if rnd < 92
    return 'kommandosoldater'
  end
  
  # Tabell 19.1 - Flottor
  def flotta
    rnd = rand(100)
    return 'rymdflottan'         if rnd < 19
    return 'havsflottan'         if rnd < 35
    return 'undervattensflottan' if rnd < 51
    return 'dimensionsflottan'   if rnd < 67
    return 'tidsflottan'         if rnd < 83
    return 'markflottan'
  end
end
