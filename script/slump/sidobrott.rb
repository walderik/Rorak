# Brottet som två misstänkta har begått tillsammans, fast de är oskyldiga till huvudbrottet. Finns inte i boken
#
# Brott#misstankta planerar sidobrottet. Sedan skrivs det ut som en egen sidohändelse, som huvuduppgiften pekar på
class Sidobrott < Berattelse
  # Texten '... har begått ett brott tillsammans: ...'
  BROTT = ['stöld av %{sak}','smuggling av %{flera_djur}','smuggling av %{vatska} i falska parfymflaskor','konstförfalskning','en konststöld','inbrott i ett bankfack','vapensmuggling (%{krigsmateriel})','försäljning av ”försäkringar”',
           'ett bedrägeri med falska kartor till %{mytisk_plats}','spridning av falska nyheter om %{gud}','fusk i en tävling i %{idrott}','illegal handel med %{stralar} på burk','illegal användning av PSI-kraften %{psi}','stöld av en helig klenod av %{material}',
           'tillverkning av falska pengar av %{material}','försäljning av %{vatska} som mirakelmedicin','stöld av hemliga ritningar till %{sak}','utpressning mot %{nagon}','olaglig avlyssning av %{nagon}','kapning av en rymdbuss','förgiftning av %{vaxter} i en parktävling',
           'olagliga tidsresor till %{tid}','ett försök att sälja %{land} till turister','förberedelser för en statskupp %{var}','framkallande av %{monster} utan tillstånd']
  
  # Hur det gick. De här texterna handlar om båda två
  HUR_DET_GICK = ['Allt gick precis som planerat, och det är de nästan besvikna över','De blev störda mitt i alltihop och fick lämna %{sak} efter sig','De har grälat ända sedan dess och talar bara med varandra genom en %{robot}robot','De tänker göra om det %{frist}',
                  'De lovade varandra att aldrig tala om det, men båda har skrivit dagbok','De gömde alla bevis %{var}, men minns inte exakt var','De gjorde det av misstag, och sedan gick det inte att sluta','De var utklädda till %{flera_djur}, och förklädnaderna hänger fortfarande på tork']
  
  # Varför sidobrottet är viktigt för huvuduppgiften. %{ena} och %{andra} är de två brottslingarna
  KOPPLINGAR = ['Samma kväll såg de skurken %{skurk}, men de kan inte berätta det utan att avslöja sig själva','%{Ena} vill erkänna allt, men %{andra} hotar att skylla huvudbrottet på gruppen i så fall','Skurken %{skurk} känner till det och använder det för att få dem att tiga',
                'Den som löser det här får veta var de egentligen var när huvudbrottet begicks','De använde samma hemliga tunnel som skurken %{skurk}, och de har en karta över den','Av en slump fick de med sig %{sak} som tillhör skurken %{skurk}, och det är ett viktigt bevis',
                'De köpte sin utrustning av %{personen}, som också har sålt saker till skurken %{skurk}']
  
  # Bestämmer brottet. Returnerar det som text, så att huvuduppgiften kan nämna det
  # undvik är huvudbrottet, så att det inte blir samma sorts brott en gång till
  def planera(personer, skurk, undvik = '')
    self.ny_berattelse(skurk)
    @personer = personer
    @brott = self.fyll(BROTT.reject{|brott| brott.scan(/[[:alpha:]]{5,}/).any?{|ord| undvik.downcase.include?(ord)}}.sample)
    @ord[:ena], @ord[:andra] = personer.map{|person| person.name}
    personer.zip(personer.reverse).each{|person, kumpan| person.attributes << "Har begått ett brott tillsammans med #{kumpan.name}: #{@brott}"}
    @scenario.planerade_bihandelser << :sidobrott
    return @brott
  end
  
  # Hela sidohändelsen. Måste vara planerad först
  def slumpa
    return [self.stycke(["#{@personer.map{|person| self.namn_och_yrke(person)}.join(' och ')} har begått ett brott tillsammans: #{@brott}",
                         "Offret är #{@scenario.offer.offer_tabell}", HUR_DET_GICK.sample, KOPPLINGAR.sample])]
  end
end
