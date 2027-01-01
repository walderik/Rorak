# Rättegång. Bygger på raderna i tabell 10 där mänskligheten ställs inför rätta och där gruppen blir anklagad för ett brott
#
# Den åtalade är :manskligheten, :gruppen eller :oskyldig, som är någon annan
#
# Egna luckor, förutom de i Berattelse#detalj:
#   %{atalad}     Den åtalade: 'mänskligheten', 'gruppen' eller ett namn
#   %{brottet}    Ett brott som någon kan vara anklagad för
#   %{rasen}      Den hypermäktiga rasen som dömer mänskligheten
class Rattegang < Berattelse
  ATALADE = [:manskligheten, :gruppen, :gruppen, :oskyldig]
  
  # Hur det börjar
  KALLELSER = {
    :manskligheten => ['Himlen öppnar sig som en gardin, och en röst dånar: "Res er!" Rasen %{rasen} har tröttnat och ställer hela mänskligheten inför rätta','Ett rekommenderat brev landar på varje planet där det bor människor. Rasen %{rasen} stämmer hela mänskligheten',
                       'Alla radioapparater i universum slår på sig själva. Rasen %{rasen} meddelar att rättegången mot mänskligheten börjar, och att det är för sent att be om ursäkt'],
    :gruppen => ['Mitt i frukosten slås dörren in av %{soldater}. Gruppen är åtalad','Gruppen går på teater, men när ridån går upp är det en rättssal, och de sitter på de anklagades bänk','Ett brev ligger på gruppens dörrmatta: "Ni är åtalade. Ta med tandborste"','Gruppen kommer hem som hjältar. Folket jublar, orkestern spelar %{musik}, och sedan blir de gripna allihop'],
    :oskyldig => ['%{Atalad} skickar ett brev från fängelset, skrivet på baksidan av en etikett: "Jag är oskyldig. Ni är de enda som kan hjälpa mig"','Hela staden har redan bestämt sig: %{atalad} är skyldig. Bara gruppen tvivlar','%{Atalad} ber gruppen om hjälp genom gallret. Rättegången har redan börjat, och ingen har berättat vad den gäller']
  }
  
  # Vad mänskligheten är anklagad för
  MANSKLIGHETENS_BROTT = ['att ha uppfunnit %{musik}','oavbrutet buller sedan stenåldern','att ha spillt %{vatska} i rymden','att ha använt universum utan att fråga om lov','obetald hyra för Jorden i %{antal} tusen år','grymhet mot %{flera_djur}','att aldrig ha läst instruktionerna','att ha gett upphov till %{soldater}',
                          'att ha tagit äran för saker som %{flera_djur} uppfann först','att vara tråkiga att titta på']
  
  DOMARE = ['Domaren är %{djur} i peruk, och alla låtsas att det är normalt','Domaren är %{personen}, som sover med öppna ögon','Domaren är en %{robot}robot som bara har lärt sig ordet "skyldig"','Domaren är %{gud}, och protokollet skrivs i eld','Domaren är en elektronhjärna, och alla svar måste lämnas på hålkort',
            'Domaren och åklagaren är samma person, men med olika hattar','Domaren är %{personen}, som helst vill tala om %{idrott}','Domaren är ett barn på sju år, och %{nagon} sitter bredvid och viskar','Domaren är blind, och vågskålarna är fastskruvade']
  
  # Åklagaren. Texten 'Hon ...'
  AKLAGARE = ['har aldrig förlorat ett mål och tänker inte börja nu','gråter vackert på beställning','kallar in %{flera_djur} som experter','har läst gruppens dagböcker högt för pressen','talar i timmar utan att andas','vill egentligen bli sångare och framför hela åtalet som %{musik}']
  
  # Försvararen. Texten 'Hon ...'
  FORSVARARE = ['har aldrig vunnit ett mål, men har en mycket fin portfölj','har förberett sig för fel rättegång','vågar bara viska','är billig, och det märks','tror inte själv på att den åtalade är oskyldig','är lysande, men bara mellan två och tre på natten','svarar på allt med citat från %{gud}','blir jagad av skulder och kan inte visa sig i dagsljus']
  
  BEVIS = ['%{sak} med fingeravtryck från %{djur}','ett suddigt fotografi av %{nagon}','ett brev undertecknat av %{gud}','en låda med %{material}','en grammofonskiva med %{musik}, där någon erkänner i bakgrunden','ett hårstrå från %{djur}','en dagbok med utrivna sidor','en flaska med %{vatska} som ingen vågar öppna','ett kvitto på %{sak}',
           'en teckning gjord av ett barn','en %{robot}robot som såg allt, men har fel kontakt','en karta över %{land} med ett kryss','ett bandat telefonsamtal där det bara hörs andetag']
  
  LAGAR = ['Enligt lagen får den åtalade inte använda ordet "nej"','Alla i salen måste bära peruk av %{material}','Den som ljuger måste dricka ett glas med %{vatska}','Alla tvister mellan advokaterna avgörs i %{idrott}','Publiken får rösta, och publiken består av %{flera_djur}','Varje fråga får bara ställas en gång och måste rimma','Allt som sägs översätts till ett språk som ingen talar och sedan tillbaka',
           'Den som nyser har erkänt']
  
  STRAFF = ['att lyssna på %{musik} i %{antal} år','förvisning till %{tid}, enkel resa','förvisning till %{mytisk_plats}','att förvandlas till %{flera_djur}','tvångsarbete i en gruva för %{material}','att bli utställd på ett museum %{var}','att glömmas bort av alla, även av sig själv']
  
  STRAFF_MANSKLIGHETEN = ['att Jorden görs om till parkeringsplats','att alla människor blir husdjur åt rasen %{rasen}','att alla människor förvandlas till %{flera_djur}','att Solen stängs av','att alla mänskliga uppfinningar tas tillbaka, i alfabetisk ordning','att Jorden flyttas till en sämre galax']
  
  UTVAGAR = ['Det går att överklaga, men överdomstolen ligger %{var}, och hissen är trasig','Domaren kan mutas med %{sak}, men bara om ingen ser det','En bortglömd lag säger att den åtalade går fri efter en seger över %{monster} i %{idrott}','Ett saknat vittne, %{personen}, kan vända alltihop, men gömmer sig %{var}','Beviset som avgör allt ligger inlåst %{var} och vaktas av %{soldater}',
             'Om ingen hittar domarens klubba måste rättegången börja om','Domaren kan övertygas av en riktigt bra historia, men har hört de flesta']
  
  # Den som egentligen är skyldig. Texten 'Hon ...'
  DEN_SKYLDIGE = ['sitter längst fram bland åhörarna och äter karameller','har själv begärt att rättegången skall hållas','betalar försvararen för att förlora','har lovat att vittna, och vittnesmålet är redan tryckt i tidningen','är så säker på sin sak att bevisen ligger framme på skrivbordet hemma','skickar blommor till den åtalade varje dag']
  
  KRANGEL = ['Den åtalade har redan erkänt för att få det överstökat','Juryn består av skurkens släktingar','Det finns redan en dom, och den skrevs innan brottet begicks','%{Personen} i juryn har somnat och får inte väckas','Någon har bytt ut alla lagböcker mot romaner','Rättegången direktsänds, och sponsorn vill ha ett dramatiskt slut','Den som vinner målet får ta hand om domarens %{flera_djur}',
             'Åklagaren och försvararen är gifta med varandra och har just grälat','Försvararen har blivit förälskad i åklagaren','Den åtalade har en dubbelgångare, %{personen}, och det är oklart vem av dem som sitter i fängelset','En folkmassa utanför kräver att få döma själva','Den åtalade är skyldig till något helt annat: %{brottet}']
  
  # Brott som någon kan bli oskyldigt anklagad för, utöver dem i Sidobrott::BROTT
  FLER_BROTT = ['mord i ett låst rum','lönnmord','slavhandel','stöld av allt uran %{var}','försök att förinta %{land}','tankekontroll av %{nagon}','hädelse mot %{gud}','att ha byggt ett ont monster i källaren','olaglig utövning av %{magi}','sabotage av en tävling i %{idrott}']
  
  # Kort, för sidohändelser
  def slumpa
    self.ny_berattelse
    return [self.stycke([self.text, 'Platsen är %{plats}', DOMARE.sample])]
  end
  
  # Bara rättegången som text. Används också av tabell 10
  def text(atalad = ATALADE.sample)
    return "mänskligheten ställs inför rätta av den hypermäktiga rasen #{@scenario.random_ras(nil, false).name}"      if atalad == :manskligheten
    return "gruppen blir anklagad för ett brott (#{self.brottet}) mot #{@scenario.offer.offer_tabell}" if atalad == :gruppen
    return "#{@scenario.roll(@scenario.upptackt.persontyp)} står oskyldigt åtalad för ett brott: #{self.brottet}"
  end
  
  # Luckan som bara finns här
  def detalj(lucka)
    return self.brottet if lucka == :brottet
    return super(lucka)
  end
  
  # Brottet som åtalet gäller. Raderna i tabell 6 går inte att använda, för de talar ofta om vem som är skyldig
  def brottet
    return self.fyll((Sidobrott::BROTT + FLER_BROTT).sample)
  end
  
  # Rättegången som huvuduppgift, berättad som en historia
  def berattelse
    atalad = ATALADE.sample
    return self.manskligheten if atalad == :manskligheten
    self.ny_berattelse(@scenario.skurk.slumpa)
    @ord[:atalad] = atalad == :gruppen ? 'gruppen' : self.namn_och_yrke(self.ny_inblandad('Oskyldigt åtalad', :is_ond => false))
    atalet = self.stycke([KALLELSER[atalad].sample, "Åtalet lyder: \"#{Tabell.stor(self.brottet)}\"", "Offret är #{@scenario.offer.offer_tabell}", 'Straffet är ' + STRAFF.sample])
    skyldig = self.stycke(["Den som egentligen är skyldig är skurken #{@skurk.name}#{self.skurkens_yrke}", '%{Skurkhon} ' + DEN_SKYLDIGE.sample] + self.tillhallet)
    return self.historia([atalet, self.ratten, self.bevisen, skyldig, self.utvagen, self.komplikation(KRANGEL)]) + @scenario.vittne.slumpa(:brott, @skurk)
  end
  
  # Hela mänskligheten inför rätta. Där finns ingen skurk att skylla på
  def manskligheten
    self.ny_berattelse
    @ord[:atalad] = 'mänskligheten'
    @ord[:rasen]  = @scenario.random_ras(nil, false).name
    atalet = self.stycke([KALLELSER[:manskligheten].sample, "Åtalet gäller #{MANSKLIGHETENS_BROTT.sample(2).join(' och ')}", 'Straffet är ' + STRAFF_MANSKLIGHETEN.sample, 'Gruppen har av någon anledning valts ut att företräda alla människor'])
    return self.historia([atalet, self.ratten, self.bevisen, self.utvagen, self.komplikation(KRANGEL.reject{|text| text =~ /skurk|dubbelgångare|folkmassa|brottet/})])
  end
  
  # Platsen, domaren, åklagaren, försvararen och reglerna
  def ratten
    aklagare   = self.namn_och_yrke(self.ny_inblandad('Åklagare i rättegången'))
    aklagare   = self.stycke(["Åklagaren är #{aklagare}", '%{Personhon} ' + AKLAGARE.sample])
    forsvarare = self.namn_och_yrke(self.ny_inblandad('Försvarare i rättegången'))
    forsvarare = self.stycke(["Försvararen är #{forsvarare}", '%{Personhon} ' + FORSVARARE.sample])
    return self.stycke(['Platsen är %{plats}', DOMARE.sample, aklagare, forsvarare, LAGAR.sample])
  end
  
  def bevisen
    bevis = BEVIS.sample(3)
    return self.stycke(["Åklagarens bevis är #{bevis[0]} och #{bevis[1]}", "Försvaret har bara #{bevis[2]}"])
  end
  
  def utvagen
    return self.stycke([UTVAGAR.sample, 'Domen faller %{frist}'])
  end
end
