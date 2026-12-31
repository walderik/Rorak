# Tabell 14 - Magi
class Magi < Tabell
  MAGITYPER = ['Nekromantik','Illusioni','Dimensionsförvrängning','Mutageni (muterar)','Blixtskjutning','Mörkermagi','Brinnande misiler-magi','Kaosmagi','Andedjur-magi',
               'Magi som kräver %{vatska}',"Formändrarmagi",'Elementarmagi','Luftmagi','Vattenmagi','Växtmagi','Spegelmagi','Vädermagi','Runmagi','Modergudinne-magi',
               'Eldmagi','Portalmagi','Naturmagi','Växtmagi','Förbannelser','Kabbalism','Helning','New Age-magi','God religiös magi','Kristallmagi','Demonologi']
  
  # Tabell 14 - Magiker
  def slumpa(simple_type = false)
      #  89-92 Naturkatastrofsmagiker [Tab. 4.1]
    if rand(100) < 4
      ras = @scenario.random_ras(false)
      return "'#{ras.name}''-magi"
    end
    if !simple_type && rand(100) < 4
      person = @scenario.ny_person({:ar_magiker => true})
      return "Magiskt med sin andebesätta #{person.name} som i sin tur kan #{person.magi}-magi"
    end
    return "#{Monster.overnat_varelse({:scenario => @scenario, :stubb => true}).typ}-tämjar-magi"    if rand(100) < 4
    return "'Skjuta #{@scenario.stralar.slumpa}'-magi"                         if rand(100) < 4
    return "Ond religiös magi till #{@scenario.overnaturligt.ond_gud}"            if rand(100) < 4
    return "Känslosam (#{@scenario.annan_handelse.kanslor}) religiös magi"         if rand(100) < 4
    return "'PSI #{@scenario.psi.slumpa}'-magi"                   if rand(100) < 4
    return "Magi som använder #{@scenario.rymdraket.material_hard}"           if rand(100) < 4
    return "'Frammana #{@scenario.djur.slumpa(false)}'-magi"               if rand(100) < 4
    return "Bionisk magi (#{@scenario.bioniskt.slumpa})"                if rand(100) < 4
    return "Generell mutageni-magi"                            if rand(100) < 1
    typer = Tabell.fyll(MAGITYPER, :vatska => @scenario.rymdraket.material_floating)
    typer.concat ['Naturkatastrofsmagi',"#{@scenario.musik.slumpa}-magi"]
    return typer.sample
  end
end
