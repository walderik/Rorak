# Tabell 28 - Strålar
class Stralar < Tabell
  # Första halvan av ordet. De som slutar med bindestreck eller mellanslag skrivs inte ihop med 'strålar'
  STRALTYPER = ['kärleks','jordbävnings','teleportations','döds','döds','döds','värme','kyl','pest','hypnos','flygnings','intelligensgivar','intelligenssugar','förstelnings','ljus',
                'gravitations','maser','X-','lasso','livsenergi',
                'antigravitations','radioaktivitets','orgon','röntgen','frys','energi','elektricitets','kraft','svaghets','förvirrings','galenskaps','förstorings','förminsknings',
                'tanke','laser','explosions','traktor','uran','svartljus','föryngrings','föråldrings','tids','skyddsfälts','reklam','dröm',
                'osynlighets','röntgen','antistrålnings','purpur','mutations','stress-','lugnande ','aggressivitetsskapande ','glädje']
  
  # Tabell 28 - strålar
  def slumpa
#34-35 Slump [Tab. 20.6]
    return 'ondskestrålar (-2 HjP/påverkan)'                         if rand(100) < 2
    return "strålar som förvandlar folk till #{@scenario.ny_ras.name}" if rand(100) < 3
    return "strålar som ger PSI-kraften '#{@scenario.psi.slumpa}'"    if rand(100) < 3
    
    typ = STRALTYPER.sample
    ut   = "strålar av #{@scenario.magi.slumpa(true)}"            if rand(100) < 3
    ut ||= "strålar av #{@scenario.musik.slumpa}"                 if rand(100) < 3
    ut ||= "strålar som väcker #{@scenario.annan_handelse.kanslor}" if rand(100) < 3
    ut ||= "strålar som får folk att #{@scenario.mutation.mutationsperiod} #{@scenario.mutation.slumpa}" if rand(100) < 3
    if rand(100) < 10
      return "#{ut} och #{typ}strålar" if ut
      forsta = STRALTYPER.sample
      return forsta.sub(/([^ -])\z/, '\1-').sub(/ \z/, '') + " och #{typ}strålar" if forsta != typ
    end
    return ut || typ + 'strålar'
  end
end
