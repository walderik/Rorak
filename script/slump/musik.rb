# Tabell 18 - Musik
class Musik < Tabell
  MUSIKTYPER = %w{dans lutaspel megastar jättesyntetisk rymdorgel orgel kyrkorgel orkester protest naturhärmande rymdtrubadur rymdopera diggerido panflöjts
                  rock jazz operette opera abstrakt meta fiol cello trum sövande}
  
  # Tabell 18 - Musiker
  def slumpa
    #  Krigsmusiker [Tab. 3]
    return "krigsmusik spelad av #{@scenario.soldater.slumpa}" if rand(100) < 5
    return "musik som spelas under tävlingar i #{@scenario.idrott.slumpa}" if rand(100) < 4
    if rand(100) < 5
      varelse = Monster.overnat_varelse({:scenario => @scenario, :stubb => true})
      return '"'+varelse.typ +  '"-musik'
    end
    return 'subtilt medryckande ' + @scenario.psi.slumpa + '-PSI-musik' if rand(100) < 5
    if rand(100) < 5
      psis = Array.new
      typer =%w(vibrafony symfoni jamsession opera operette jamsession)
      (1+rand(3)).times { psis << @scenario.psi.slumpa }
      return psis.join('- och ') + '-psionisk ' + typer.sample
    end
    if rand(100) < 4
      askadning = Bem.livsaskadning(@scenario)
      return askadning.capitalize + ' religiös musik till ' + @scenario.overnaturligt.ond_gud if askadning.include? 'ond'
      return askadning.capitalize + ' religiös musik'
    end
    return "folkmusik från #{@scenario.plats.land}"   if rand(100) < 5
    return "#{@scenario.random_ras.name}-#{%w(folkmusik musik musik populärmusik begravningsmusik opera).sample}" if rand(100) < 6
    musiker = MUSIKTYPER
#    return "#{musiker.sample}-musik komponerad av magiker med #{@scenario.magi.slumpa(true)}" if rand(100) < 4
    return musiker.sample + '-musik'
  end
end
