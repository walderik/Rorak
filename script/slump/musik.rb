# Tabell 18 - Musik
class Musik < Tabell
  MUSIKTYPER = ['dansmusik','lutspel','megastjärnemusik','jättesyntetisk musik','rymdorgelmusik','orgelmusik','kyrkorgelmusik','orkestermusik','protestmusik','naturhärmande musik',
                'rymdtrubadurmusik','rymdopera','didgeridoomusik','panflöjtsmusik','rockmusik','jazz','operett','opera','abstrakt musik','metamusik','fiolmusik','cellomusik',
                'trummusik','sövande musik']
  
  # Tabell 18 - Musiker
  def slumpa
    #  Krigsmusiker [Tab. 3]
    return "krigsmusik spelad av #{@scenario.soldater.slumpa}" if rand(100) < 5
    return "musik som spelas under tävlingar i #{@scenario.idrott.slumpa}" if rand(100) < 4
    if rand(100) < 5
      varelse = Monster.overnat_varelse({:scenario => @scenario, :stubb => true})
      return "musik av #{Tabell.en(varelse.typ_text)}"
    end
    return "subtilt medryckande PSI-musik (#{@scenario.psi.slumpa})" if rand(100) < 5
    if rand(100) < 5
      psis = Array.new
      typer =%w(vibrafony symfoni jamsession opera operett jamsession)
      (1+rand(3)).times { psis << @scenario.psi.slumpa }
      return "psionisk #{typer.sample} (#{Tabell.lista(psis.uniq)})"
    end
    if rand(100) < 4
      askadning = Bem.livsaskadning(@scenario)
      return askadning + ' religiös musik till ' + @scenario.overnaturligt.gudanamn if askadning.include? 'ond'
      return askadning + ' religiös musik'
    end
    return "folkmusik från #{@scenario.plats.land}"   if rand(100) < 5
    return "#{@scenario.random_ras.name}-#{%w(folkmusik musik musik populärmusik begravningsmusik opera).sample}" if rand(100) < 6
    musiker = MUSIKTYPER
#    return "#{musiker.sample}-musik komponerad av magiker med #{@scenario.magi.slumpa(true)}" if rand(100) < 4
    return musiker.sample
  end
end
