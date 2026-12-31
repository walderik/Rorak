# Tabell 3 (andra listan) - Ofärdigheter, alltså sådant som människor inte kan göra. Den här delen är för robotar och androider
#
# BeM:ar får sina ofärdigheter i Bem, och där finns också den allmänna listan, Bem.no_skill
class Ofardighet < Tabell
  CHANS_EFTER_TYP = 80 # Procents chans att en ofärdighet passar robotens typ. Annars blir det vilken som helst
  CHANS_ROBOT = 50 # Procents chans att en android får en ofärdighet från någon robottyp, när det inte blir en ur ANDROIDER
  
  # Typerna är de som finns i Person::ROBOTAR och Person::FLER_ROBOTAR
  EFTER_ROBOTTYP = {
    %w(städ gatsopar tvättstuge desinfektions) =>
      ['Suga upp allt inom fem meter','Spruta %{vatska}','Desinficera med %{stralar}','Se smuts genom väggar','Äta sopor'],
    %w(soptunne) =>
      ['Äta fiender','Äta sopor','Komprimera %{sak} till en liten kub','Pansar','Slemma'],
    %w(diskmaskins diskar) =>
      ['Spruta kokande %{vatska}','Kasta %{sak} med dödlig precision','Värme','Tåla kokande vatten'],
    %w(mangel) =>
      ['Platta till %{mobel}','Krossa','Värme'],
    %w(hushålls nany betjänts butler påklädar) =>
      ['Fälla ut åtta extra armar','Höra viskningar genom flera väggar','Dyka upp ljudlöst','Ha tio uppgifter igång samtidigt','Sända ut %{stralar}'],
    %w(fiskare) =>
      ['Leva under vatten','Skjuta harpuner','Locka till sig %{fiskar} med radiovågor','Se genom grumligt vatten'],
    %w(dykar badmästar) =>
      ['Leva under vatten','Pansar','Titta långt under vatten','Blåsa upp sig till en livbåt','Tåla enormt tryck'],
    %w(brytar gräv ökengrävar) =>
      ['Gräva sig genom berg','Mala','Krossa','Känna av %{material} genom marken','Pansar'],
    %w(dödgrävar) =>
      ['Gräva sig genom berg','Känna lukten av död','Se andar','Tala med de döda','Väcka %{flera_djur} från de döda'],
    %w(borrar håltagar) =>
      ['Borra hål i %{material}','Mala','Röntgensyn','Skjuta borrspetsar'],
    %w(gatuarbetar vägläggare) =>
      ['Mala','Spruta het asfalt','Platta till %{mobel}','Ostoppbar'],
    %w(byggarbetar murar grovarbetar hamnsjåar dräng) =>
      ['Lyfta tio ton','Krossa','Fälla ut en lyftkran','Pansar','Bygga en mur av %{material} på en minut'],
    %w(strids) =>
      ['Skjuta projektiler av %{material}','Pansar','Målsöka','Regenerera','Skjuta %{stralar}','Ostoppbar','Skydda sig med %{magi}'],
    %w(soldat) =>
      ['Skjuta projektiler av %{material}','Pansar','Målsöka','Radiovågor','Explodera'],
    %w(invasions) =>
      ['Skjuta projektiler av %{material}','Rymdtidsvävshoppa','Bygga kopior av sig själv','Flyga','Störa ut all radiotrafik','Pansar'],
    %w(mördar döds) =>
      ['Målsöka','Skjuta %{stralar}','Mala','Ostoppbar','Explodera','Fälla ut knivar av %{material}'],
    %w(lönnmördar) =>
      ['Osynlighet','Målsöka','Skjuta pilar doppade i %{vatska}','Röra sig helt ljudlöst','Imitera rösten hos %{nagon}'],
    %w(nöjes disco) =>
      ['Sända ut bländande ljus i alla färger','Spela %{musik} ur magen','Visa rörliga bilder','Hypnotisera %{flera_djur} med blinkande lampor','Visa rörliga bilder från %{land}'],
    %w(dans) =>
      ['Rotera i trehundra varv i minuten','Ignorera gravitationen','Hypnotisera %{flera_djur} med sin dans','Studsa'],
    %w(artist publik) =>
      ['Visa rörliga bilder','Imitera rösten hos %{nagon}','Dela sig','Applådera så att väggar rämnar','Framföra %{musik} med tio röster samtidigt'],
    %w(fabriksarbetar gjuteri) =>
      ['Tåla smält metall','Bygga kopior av sig själv','Stöpa delar av %{material}','Arbeta utan paus i hundra år','Värme'],
    %w(diplomat politiker) =>
      ['Tala alla kända språk','Känna av lögner','Sända ut övertygande strålar','Se ut som motpartens favoritperson'],
    %w(spejar scout) =>
      ['Titta långt','Röntgensyn','Osynlighet','Radarsinne','Se i totalt mörker'],
    %w(spion) =>
      ['Osynlighet','Röntgensyn','Höra viskningar genom flera väggar','Imitera rösten hos %{nagon}','Avlyssna radiovågor','Se allt som händer i %{land}'],
    %w(pilot navigatörs) =>
      ['Flyga','Rymdtidsvävshoppa','Räkna ut hyperrymdshopp utan räknesticka','Känna stjärnornas dragningskraft','Radiovågor'],
    %w(flygmaskins) =>
      ['Flyga','Målsöka','Skjuta projektiler av %{material}','Fälla ut vingar','Titta långt'],
    %w(chaufförs) =>
      ['Förvandla sig till ett fordon','Se runt hörn','Känna av farthinder på en mils avstånd','Radarsinne'],
    %w(översättar) =>
      ['Tala alla kända språk','Tala med %{flera_djur}','Förstå alla språk från %{tid}','Telepati','Sjunga %{musik} på alla språk'],
    %w(antropolog) =>
      ['Tala alla kända språk','Månggenerationsminne','Se ut som en infödd från %{land}'],
    %w(predikant) =>
      ['Gudsemulering (%{gud})','Frammana %{monster}','Sända ut välsignande strålar','Tala så att det hörs på hela planeten','Få en vision av %{mytisk_plats}'],
    %w(leksaks lillebrors) =>
      ['Studsa','Krympa','Tåla att kastas från hög höjd','Bygga om sig själv till %{sak}'],
    %w(meka reparatörs fixar) =>
      ['Regenerera','Bygga kopior av sig själv','Prata med maskiner','Fälla ut hundratals verktyg','Laga %{sak} utan reservdelar'],
    %w(skruvar bultar svets) =>
      ['Skjuta bultar av %{material}','Bränna','Sammanfoga %{material} med vad som helst','Fälla ut hundratals verktyg','Magnetisk'],
    %w(hammar smed hovslagar böjar) =>
      ['Krossa','Böja %{material} med bara händerna','Bränna','Tåla smält metall','Orsaka jordbävningar med ett slag'],
    %w(kompis bästis) =>
      ['Fylla andra med %{kansla}','Regenerera','Sända ut glädjestrålar','Alltid veta var vännerna finns','Ge energi'],
    %w(hisskötare) =>
      ['Ignorera gravitationen','Rymdtidsvävshoppa mellan våningar','Klättra på släta väggar','Förlänga sig tio våningar uppåt'],
    %w(polis fångvaktar vakt) =>
      ['Skjuta förlamningsstrålar','Känna av lögner','Röntgensyn','Tjuta som en siren','Se i totalt mörker','Pansar'],
    %w(livvakts) =>
      ['Pansar','Kasta sig framför kulor snabbare än ljudet','Skapa kraftfält','Känna av onda avsikter','Osårbar'],
    %w(armbrytar hållafast) =>
      ['Omöjlig att rubba','Krossa','Lyfta tio ton','Låsa fast vad som helst i sitt grepp','Magnetisk'],
    %w(boxnings tränar) =>
      ['Skjuta iväg sina nävar','Krossa','Studsa','Regenerera','Slå hundra slag i sekunden','Bli bäst på %{idrott} på en minut'],
    %w(symaskins skräddar) =>
      ['Sy ihop vad som helst','Skjuta nålar av %{material}','Tillverka en förklädnad på en minut','Sy ihop sår','Mala'],
    %w(knypplar repslagar tråddragar) =>
      ['Spinna nät av %{material}','Klättra på släta väggar','Skjuta lasso av %{material}','Se i mikroskopisk skala'],
    %w(smugglar) =>
      ['Gömma %{sak} i en annan dimension','Vara osynlig för radar','Osynlighet','Ha ett hemligt fack med plats för %{djur}'],
    %w(försäljar kassapparats) =>
      ['Räkna svåra tal','Hypnotisera kunder','Läsa av hur mycket pengar någon har','Skjuta iväg kassalådan','Tillverka %{sak} på en minut'],
    %w(trädgårdstomte trädgårdsmästar plantage) =>
      ['Prata med växter','Få växter att växa på en sekund','Spruta %{vatska}','Tillverka solsken','Stå helt orörlig i åratal','Hålla borta %{insekter}'],
    %w(skadedjursbekämpar) =>
      ['Spruta %{vatska}','Styra %{insekter}','Skjuta %{stralar}','Krympa','Äta fiender'],
    %w(grönsakshackar) =>
      ['Mala','Skjuta knivar av %{material}','Hacka sönder %{material}','Äta fiender'],
    %w(räknestickehanterar tidmätar måttbands våg) =>
      ['Räkna svåra tal','Mäta allt på ett ögonkast','Titta nära','Spå framtiden genom sannolikhetskalkyl','Alltid veta exakt vad klockan är'],
    %w(urverks) =>
      ['Dra upp sig själv och bli dubbelt så snabb','Stanna tiden i en sekund','Alltid veta exakt vad klockan är','Resa i tiden till %{tid}'],
    %w(vampyr) =>
      ['Dricka elektricitet','Hypnotisera %{flera_djur} med blicken','Flyga','Bli dimma','Regenerera','Förvandla sig till %{djur}'],
    %w(fladdermus) =>
      ['Flyga','Radarsinne','Se i totalt mörker','Skrika sönder %{material}'],
    %w(zombie) =>
      ['Regenerera','Ostoppbar','Fortsätta även utan huvud','Smitta andra med %{kansla}','Äta hjärnor'],
    %w(bensinpumps) =>
      ['Spruta brinnande %{vatska}','Explodera','Ge energi','Bränna'],
    %w(domar jurist advokat) =>
      ['Känna av lögner','Minnas varenda lag i universum','Se in i det förflutna','Tala så att alla måste lyda'],
    %w(läkar sjukskötar blodprovs) =>
      ['Röntgensyn','Hela %{flera_djur}','Titta nära','Känna av sjukdomar på håll','Skjuta sprutor med %{vatska}','Ge energi'],
    %w(kirurg) =>
      ['Röntgensyn','Fälla ut knivar av %{material}','Titta nära','Skära med %{stralar}','Byta ut %{kroppsdel} på sekunder'],
    %w(utomjordisk) =>
      ['Rymdtidsvävshoppa','Telepati','Mångdimensionalogi','Ignorera gravitationen','Transmutera saker till %{material}','PSI-kraften %{psi}'],
    %w(hund) =>
      ['Spåra %{flera_djur} mellan planeter','Se i totalt mörker','Höra ultraljud','Skälla sönder %{material}'],
    %w(katt) =>
      ['Alltid landa på fötterna','Se i totalt mörker','Ha nio liv','Röra sig helt ljudlöst','Klättra på släta väggar','Jaga %{flera_djur}'],
    %w(kanin) =>
      ['Hoppa över hus','Bygga kopior av sig själv','Höra ultraljud','Gräva sig genom berg'],
    %w(häst) =>
      ['Galoppera i ljudhastighet','Flyga','Dra tio ton','Förvandla sig till ett fordon','Springa ikapp %{flera_djur}'],
    %w(kock matlagnings soppkokar) =>
      ['Värme','Laga mat av %{material}','Spruta kokande %{vatska}','Känna smaken av gift på håll','Kyla'],
    %w(bagar sockerbagar) =>
      ['Värme','Spruta grädde','Jäsa till dubbel storlek','Skjuta kanelbullar','Laga mat av %{material}'],
    %w(kaffebryggar) =>
      ['Spruta kokande kaffe','Värme','Se till att ingen kan somna','Ge energi'],
    %w(rörrensar) =>
      ['Förlänga sina armar hundra meter','Krympa','Spruta %{vatska}','Ta sig genom vilket rör som helst','Bli vätska'],
    %w(tavelhängar vaktmästar) =>
      ['Klättra på släta väggar','Öppna alla lås','Skjuta spikar av %{material}','Fälla ut hundratals verktyg','Mäta allt på ett ögonkast'],
    %w(konstnärs målare) =>
      ['Byta färg','Spruta %{vatska}','Måla så verkligt att bilden får liv','Skapa hologram av %{djur}','Se fler färger än människor'],
    %w(toalettpapperhållar) =>
      ['Linda in fiender på en sekund','Skjuta iväg pappersrullar','Oändligt förråd av papper','Bygga kopior av sig själv'],
    %w(förpackar stämpel sorterings) =>
      ['Packa ner %{mobel} i en tändsticksask','Skjuta klister','Arbeta hundra gånger snabbare än en människa','Aldrig glömma ett ansikte'],
    %w(lärar rektors bibliotekarie) =>
      ['Minnas varenda bok i universum','Se bakom ryggen','Tysta alla ljud','Ladda över kunskap om %{idrott} till andra','Visa rörliga bilder'],
    %w(författar berättar) =>
      ['Minnas varenda bok i universum','Få berättelser att bli verklighet','Imitera rösten hos %{nagon}','Hypnotisera %{flera_djur} med sin röst'],
    %w(elektriker) =>
      ['Skjuta blixtar','Ge energi','Magnetisk','Styra elektriska apparater på håll','Elektrisk stöt'],
    %w(bud) =>
      ['Springa i ljudhastighet','Flyga','Rymdtidsvävshoppa','Målsöka','Hitta vem som helst i universum'],
    %w(kamera) =>
      ['Visa rörliga bilder','Titta långt','Titta nära','Blända med blixten','Röntgensyn','Minnas allt','Fotografera det som hände i %{tid}'],
    %w(bandspelar gramofon) =>
      ['Spela upp gamla samtal','Spela %{musik} på outhärdlig volym','Imitera rösten hos %{nagon}','Höra viskningar genom flera väggar'],
    %w(morse) =>
      ['Radiovågor','Avlyssna radiovågor','Störa ut all radiotrafik','Knacka så att det hörs på andra sidan planeten'],
    %w(bergsbestigar) =>
      ['Klättra på släta väggar','Skjuta änterhakar','Kyla','Ignorera gravitationen','Klara sig utan syre'],
    %w(jultomte) =>
      ['Flyga','Besöka alla hem på en natt','Rymma allt i en enda säck','Ta sig genom skorstenar','Se vem som har varit snäll','Ta fram %{sak} ur en säck'],
    %w(sekreterar byråkrat personalchefs) =>
      ['Minnas varje formulär i universum','Fylla i tusen formulär i sekunden','Ha tio uppgifter igång samtidigt','Känna av lögner','Tråka ut folk till sömns'],
    %w(äventyrar) =>
      ['Flyga','Regenerera','Ostoppbar','Känna av fällor','Skjuta %{stralar}','Hitta vägen till %{mytisk_plats}'],
    %w(sovar) =>
      ['Söva alla i närheten','Gå in i andras drömmar','Stå helt orörlig i åratal','Regenerera'],
    %w(produktprovar) =>
      ['Osårbar','Regenerera','Äta %{mobel}','Analysera vad som helst genom att smaka på det','Dricka %{vatska}'],
    ['åker runt och säger pip-'] =>
      ['Radarsinne','Radiovågor','Ultraljud','Prata med maskiner','Slå ut elektronik med ett pip'],
    ['liten svart låda-'] =>
      ['Osårbar','Minnas allt','Ladda över kunskap om %{idrott} till andra','Mångdimensionalogi','Rymma %{mobel} utan att det syns'],
    ['heja på-','göra gladare-'] =>
      ['Sända ut glädjestrålar','Ge energi','Tala så att det hörs på hela planeten','Fylla andra med %{kansla}'],
    ['slå larm-'] =>
      ['Tjuta som en siren','Radiovågor','Känna av faror innan de händer','Se i totalt mörker','Skrika sönder %{material}']
  }
  
  # Androider ser ut som människor och är ofta kallt logiska
  ANDROIDER = ['Hypnotisera %{flera_djur}','Hypnotisera med blicken','Imitera rösten hos %{nagon}','Se ut som %{nagon}','Räkna svåra tal','Stänga av känslan %{kansla}',
               'Skjuta projektiler av %{material}','Skjuta %{stralar}','Flyga','Regenerera','Fortsätta även utan huvud','Minnas allt','Känna av lögner','Lyfta tio ton','Osårbar',
               'Klara sig utan syre','Prata med maskiner','Styra elektriska apparater på håll','Se i totalt mörker','Röntgensyn','Springa i ljudhastighet','Bli flytande %{material}',
               'Fälla ut %{sak}','Bygga kopior av sig själv','Stå helt orörlig i åratal','Räkna ut vad folk tänker göra härnäst','Ladda över sig själv till en ny kropp',
               'Ta sig in i vilken elektronhjärna som helst','Utföra %{idrott} helt felfritt','Spela %{musik} helt utan känsla','Förvandla sin arm till %{sak}','Ha %{kroppsdel} av %{material}',
               'Använda %{magi}','PSI-kraften %{psi}','Minnas livet i %{tid}','Dricka %{vatska}','Lyfta %{djur} med ett finger','Byta utseende till en infödd från %{land}']
  
  # Ofärdigheterna som en robot eller android har. Antalet följer samma chanser som för BeM:ar
  # robottyp är till exempel 'kock' för en kockrobot, eller nil om den är okänd
  def slumpa(robottyp = nil, ar_android = false)
    antal = 1
    antal += 1 if rand(100) < 30
    antal += 1 if rand(100) < 10
    antal += 1 if rand(100) < 3
    passande = self.efter_robottyp(robottyp)
    passande = ANDROIDER if passande.blank? && ar_android
    ofardigheter = Array.new
    while ofardigheter.length < antal
      ofardigheter << self.en_ofardighet(passande, ar_android)
      ofardigheter.uniq!
    end
    return ofardigheter
  end
  
  # Listan för en robottyp, eller nil om typen inte finns med
  def efter_robottyp(robottyp)
    par = EFTER_ROBOTTYP.find{|typer, ofardigheter| typer.include?(robottyp)}
    return par.present? ? par.last : nil
  end
  
  def en_ofardighet(passande, ar_android = false)
    return self.fyll(passande.sample) if passande.present? && rand(100) < CHANS_EFTER_TYP
    return self.fran_robot            if ar_android && rand(100) < CHANS_ROBOT
    return Tabell.stor(Bem.no_skill(@scenario))
  end
  
  # En ofärdighet från vilken robottyp som helst
  def fran_robot
    return self.fyll(EFTER_ROBOTTYP.values.sample.sample)
  end
  
  # En ofärdighet från en robot eller en android. Används för BeM:ar
  def fran_robot_eller_android
    return rand(100) < 60 ? self.fran_robot : self.fyll(ANDROIDER.sample)
  end
  
  # Fyll i luckorna i en ofärdighet. Slår bara på de tabeller som behövs
  def fyll(text)
    return text.gsub(/%\{(\w+)\}/){ self.detalj($1.to_sym) }
  end
  
  # Slå på den tabell som hör till luckan
  def detalj(lucka)
    case lucka
    when :djur         then return Tabell.en(@scenario.djur.slumpa)
    when :flera_djur   then return @scenario.djur.slumpa(false)
    when :fiskar       then return @scenario.djur.fisk(false)
    when :gud          then return @scenario.overnaturligt.gudanamn
    when :idrott       then return @scenario.idrott.slumpa(false)
    when :insekter     then return @scenario.djur.insekt(false)
    when :kansla       then return @scenario.annan_handelse.kanslor
    when :kroppsdel    then return @scenario.mutation.kroppsdel
    when :land         then return @scenario.plats.land
    when :magi         then return @scenario.magi.slumpa(true)
    when :material     then return @scenario.rymdraket.material_hard
    when :mobel        then return @scenario.sak.mobel(false)
    when :monster      then return Tabell.en(@scenario.overnaturligt.monstertyp.sub(/ \(.*/m, ''))
    when :musik        then return @scenario.musik.slumpa
    when :mytisk_plats then return @scenario.plats.mytisk_plats
    when :nagon        then return Tabell.en(Person::YRKEN.sample.sub(/\A./){|c| c.downcase})
    when :psi          then return "'#{@scenario.psi.slumpa}'"
    when :sak          then return @scenario.sak.verktyg(false)
    when :stralar      then return @scenario.stralar.slumpa
    when :tid          then return @scenario.annan_handelse.tidshopp
    when :vatska       then return @scenario.rymdraket.material_floating
    end
  end
end
