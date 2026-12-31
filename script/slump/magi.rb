# Tabell 14 - Magi
class Magi < Tabell
  MAGITYPER = ['nekromantik','illusionism','dimensionsförvrängning','mutageni (muterar)','blixtskjutning','mörkermagi','magi med brinnande missiler','kaosmagi','andedjursmagi',
               'magi som kräver %{vatska}',"formändrarmagi",'elementarmagi','luftmagi','vattenmagi','växtmagi','spegelmagi','vädermagi','runmagi','modergudinnemagi',
               'eldmagi','portalmagi','naturmagi','växtmagi','förbannelser','kabbalism','helande magi','New Age-magi','god religiös magi','kristallmagi','demonologi']
  
  # Tabell 14 - Magiker
  def slumpa(simple_type = false)
      #  89-92 Naturkatastrofsmagiker [Tab. 4.1]
    if rand(100) < 4
      ras = @scenario.random_ras(false)
      return "magi från rasen #{ras.name}"
    end
    if !simple_type && rand(100) < 4
      person = @scenario.ny_person({:ar_magiker => true})
      return "magi genom sin andebesatta vän #{person.name}, som i sin tur kan #{person.magi}"
    end
    return "magi för att tämja #{Tabell.en(@scenario.overnaturligt.monstertyp)}"    if rand(100) < 4
    return "magi som skjuter #{@scenario.stralar.slumpa}"                         if rand(100) < 4
    return "ond religiös magi till #{@scenario.overnaturligt.gudanamn}"            if rand(100) < 4
    return "känslosam (#{@scenario.annan_handelse.kanslor}) religiös magi"         if rand(100) < 4
    return "magi som ger PSI-kraften '#{@scenario.psi.slumpa}'"                   if rand(100) < 4
    return "magi som använder #{@scenario.rymdraket.material_hard}"           if rand(100) < 4
    return "magi som frammanar #{@scenario.djur.slumpa(false)}"               if rand(100) < 4
    return "bionisk magi (#{@scenario.bioniskt.slumpa})"                if rand(100) < 4
    return "generell mutagenimagi"                            if rand(100) < 1
    typer = Tabell.fyll(MAGITYPER, :vatska => @scenario.rymdraket.material_floating)
    typer.concat ['naturkatastrofsmagi',"magi genom #{@scenario.musik.slumpa}"]
    return typer.sample
  end
end
