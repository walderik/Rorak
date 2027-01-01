# Tidsresa. Bygger på raderna om tid i tabell 10, och använder tabell 10.4 Tidshopp och 10.4.1 Inblandning i annan_handelse.rb
#
# Det finns tre sorters tidsresor:
#   :hopp     Gruppen hamnar i en annan tid och måste hitta hem
#   :slinga   Samma dag börjar om, gång på gång
#   :vilse    Någon från en annan tid hamnar hos gruppen
#
# Egna luckor, förutom de i Berattelse#detalj:
#   %{malet}      Tiden som det handlar om, till exempel 'Neros Rom' eller 'år 2831'. Går bara att använda efter 'till' eller 'från'
class Tidsresa < Berattelse
  CHANS_SKURK = 70 # Procents chans att en skurk är inblandad
  
  # Hur gruppen hamnar fel i tiden
  AVFARDER = ['Någon i gruppen lutar sig mot fel spak på ett museum. Det blixtrar till, och hela gruppen skickas till %{malet}','%{Personen} bjuder på en provtur i sin nya tidsmaskin. Den går bara åt ett håll, och det är till %{malet}',
              'Mitt under middagen börjar klockan på väggen gå baklänges. Före desserten har hela gruppen flyttats till %{malet}','Gruppens rymdraket träffas av %{stralar} och slungas till %{malet}','Gruppen somnar på nattbussen och vaknar vid ändhållplatsen. Bussen har gått till %{malet}',
              'Ett brev med gruppens egen handstil ligger på bordet: "Gör er redo. I kväll skickas ni till %{malet}". Det stämmer på minuten','En besvärjelse med %{magi} skulle bara diska disken. I stället skickar den gruppen till %{malet}','Gruppen kliver in i en hiss och trycker på fel knapp. Hissen går till %{malet}']
  
  FRAMME = ['Det första de möter är %{flera_djur}, och de ser hungriga ut','Folket där tror att gruppen är utsänd av %{gud}, och det är bäst att de fortsätter att tro det','Gruppen blir genast gripen för sina konstiga kläder','Någon där har väntat på dem i %{antal} år och har deras porträtt på väggen',
            'Allt ser ut som i historieböckerna, utom att alla spelar %{musik}','Ingen där verkar förvånad. Det kommer visst tidsresenärer varje tisdag','Gruppen anländer mitt i en tävling i %{idrott} och råkar vinna','%{Personen} bor redan där sedan %{antal} år tillbaka och kommer från samma tid som gruppen',
            'Där pågår en jakt på häxor, och %{nagon} pekar på gruppen']
  
  # Vad skurken tänker göra i det förflutna eller i framtiden. Texten 'Hon ...'
  PLANER = ['säljer %{krigsmateriel} till alla som vill ha','vill se till att gruppens förfäder aldrig träffas','köper upp all mark där %{land} kommer att ligga','tänker uppfinna %{sak} före alla andra och bli ofantligt rik','vill varna sig själv för gruppen','har låtit utropa sig till gud, och templet är redan halvfärdigt',
            'tänker byta ut alla historieböcker mot sina egna memoarer','samlar på berömda personer och har redan %{antal} stycken i en bur','vill stoppa uppfinningen av %{musik}, och det är svårt att inte hålla med']
  
  # Vad gruppen har ställt till med. Texten 'Gruppen har redan råkat ...'
  MISSODEN = ['skrämma bort %{flera_djur} som skulle ha blivit viktiga senare','tappa %{sak}, och folket har börjat tillbe fyndet','hindra %{nagon} från att träffa sin blivande kärlek','lära ett barn att spela %{musik}, långt före sin tid','bjuda en härskare på %{vatska}, och nu vill hela hovet ha mer',
              'vinna ett krig som borde ha slutat oavgjort','trampa på en mycket viktig fjäril','berätta hur allt kommer att sluta för %{personen}, som genast började skriva en bok','bli avmålade på en vägg som turister kommer att fotografera']
  
  # Vad som händer annars. Texten 'Om det inte ställs till rätta ...'
  NUTIDEN = ['har %{land} aldrig funnits när gruppen kommer hem','är det %{flera_djur} som styr universum när gruppen kommer hem','finns det inga rymdraketer när gruppen kommer hem','talar alla bara på vers när gruppen kommer hem','har någon i gruppen aldrig blivit född','bor redan några andra i gruppens hus, och de är också gruppen',
             'är %{idrott} den enda tillåtna religionen när gruppen kommer hem','är allting precis som vanligt när gruppen kommer hem, utom att alla är rädda för %{sak}']
  
  HEMVAGAR = ['Tidsmaskinen är hel, men den drivs med %{vatska}, och det är svårt att få tag på','Tidsmaskinen har gått sönder, och det enda som kan ersätta den trasiga delen är %{sak} av %{material}','Den enda vägen hem är en blixt som kommer att slå ner i ett torn','%{Personen} kan bygga en ny tidsmaskin, men har aldrig hört talas om elektricitet',
              'Tidspolisen kan skjutsa hem dem, men kräver att få se giltiga biljetter','Det finns en dörr som leder hem, men den vaktas av %{monster}','Gruppen har redan räddat sig själva. Nu gäller det bara att lista ut hur de gjorde','En ritual med %{vaxter} och %{musik} för dem hem, om alla tänker på samma dag']
  
  # Samma dag om och om igen
  SLINGOR = ['Gruppen vaknar av %{musik} på radion, äter frukost och märker att de har gjort allt det här förut. Det är %{antal}:e gången samma dag börjar','Varje midnatt hoppar klockan tillbaka till morgonen, och bara gruppen märker det','Tidningen har samma datum i dag som i går, och i förrgår. Ingen annan tycker att det är konstigt',
             'Kyparen spiller %{vatska} på samma hjälte för %{antal}:e gången, och ber om ursäkt med exakt samma ord']
  
  DUBBLETTER = ['Gruppen möter dessutom sig själva från i går, som gör konstiga saker och inte vill förklara varför','Varje varv blir det en grupp till av hjältarna, och snart är matsalen full','Några andra hjältar sitter vid bordet intill. Det är gruppen själva, %{antal} varv senare, och de skakar på huvudet',
                'Gruppen hittar lappar med sin egen handstil: "Gör INTE om det där med %{djur}"']
  
  MINNS = ['Den enda mer som minns är %{personen}, och %{personhon} har inte sovit på flera veckor','%{Personen} minns också allt, men trivs utmärkt och vill att det fortsätter','%{Personen} har varit fast i samma dag i %{antal} år och har hunnit lära sig allt utom hur man kommer ut']
  
  UTVAGAR = ['Slingan bryts om dagen slutar lyckligt för %{nagon}, men ingen vet vad som krävs','Slingan hålls igång av en apparat som sänder ut %{stralar}, och den står gömd %{var}','Slingan bryts om alla grupperna gör exakt samma sak samtidigt','Slingan bryts om någon vågar göra något riktigt oväntat med %{sak}',
             'Det är %{gud} som har hakat upp sig, och någon måste knacka försiktigt']
  
  # Besökaren från en annan tid. Texten 'Kalle Svensson (kock) ...'
  ANKOMSTER = ['ramlar ut ur gruppens garderob och undrar vilket år det är. Resan började i en helt annan tid, och biljetten är stämplad från %{malet}','står plötsligt mitt i gruppens rymdraket, rykande och förvånad, direkt från %{malet}','knackar på dörren och ber att få låna en tidsmaskin för att komma hem. %{Personhon} kommer från %{malet}',
               'har tinats upp ur ett block av %{material} och kommer från %{malet}','dimper ner i gruppens soppa. %{Personhon} kommer från %{malet} och är mycket hungrig']
  
  MED_SIG = ['%{Personhon} har %{flera_djur} med sig, och de trivs redan alldeles för bra','%{Personhon} tror att telefonen är en ond ande och att %{robot}robotar är änglar','%{Personhon} bär på %{sak} som inte borde finnas än','%{Personhon} talar ett språk som ingen förstår, men sjunger gärna %{musik}',
             '%{Personhon} vet saker om gruppens framtid och blir blek varje gång någon frågar','%{Personhon} har redan sålt sin plats i historien till %{nagon}']
  
  SAKNAD = ['I sin egen tid skulle %{personhon} ha grundat %{land}. Nu börjar det suddas ut från kartorna','I sin egen tid skulle %{personhon} ha uppfunnit %{sak}. Nu försvinner de en efter en, mitt i handen på folk','I sin egen tid skulle %{personhon} ha stoppat %{monster}. Det är just därför marken skakar',
            'I sin egen tid skulle %{personhon} ha blivit släkt med någon i gruppen. Den hjälten börjar redan bli genomskinlig','I sin egen tid var %{personhon} en fruktansvärd härskare, och alla har fått det mycket bättre sedan i går']
  
  JAGAR = ['vill behålla besökaren i nutiden, för då försvinner gruppen','tänker byta plats med besökaren och bli härskare i en annan tid','vill visa upp besökaren på turné mot betalning','har lovat att leverera besökaren till %{gud}','behöver besökarens minnen för att hitta %{mytisk_plats}']
  
  KRANGEL = ['Tidspolisen har utfärdat en arresteringsorder på gruppen för ett brott som de begår i nästa vecka','Den som gruppen litar mest på är en äldre upplaga av skurken eller av någon i gruppen','Om gruppen lyckas har resan aldrig ägt rum, och då lyckas de inte',
             'Allt som gruppen gör har redan skett och finns avbildat på en gobeläng. Sista biten är bortriven','Tiden går fortare för gruppen. De har redan fått grått hår','En till likadan grupp dyker upp och påstår att de är originalen',
             'Det som gruppen minns från i går stämmer inte längre med tidningarna','Alla klockor har slutat samarbeta och visar varsin tid']
  
  # Passar bara när gruppen är i en annan tid
  KRANGEL_HOPP = ['Någon i gruppen har just mött sin egen farmor, och hon är mycket söt','En andra tidsmaskin har kommit, och ut kliver gruppen, mycket arga','%{Personen} har smugit med på resan och vill inte åka hem igen','Den här tiden är bara en mycket noggrann kuliss, byggd av %{nagon}',
                  'Alla i den andra tiden har läst en bok om gruppen och vet hur det går','Den som kommer hem först får bestämma hur historien ser ut','Någon i gruppen finns med på en berömd målning från den tiden, med krona på huvudet','Tidsmaskinen har blivit utnämnd till helgedom, och ingen får röra den']
  
  # Hur besökaren kan komma hem
  HEMVAGAR_BESOKARE = ['Den enda tidsmaskinen ägs av %{personen}, som bara lånar ut den till den som vinner över %{personhenne} i %{idrott}','För att skicka hem besökaren krävs %{sak}, %{vatska} och en hel stads elektricitet','Det går att öppna en dörr tillbaka med %{magi}, men den går åt båda hållen',
                       'Ett museum %{var} har en tidsmaskin i ett glasskåp. Vakterna är %{soldater}','Tidspolisen hämtar besökaren gratis, men raderar alla som har talat med besökaren','Besökaren kan bara åka hem om någon annan stannar kvar i stället']
  
  SORTER = [:hopp, :hopp, :hopp, :slinga, :vilse]
  
  # Kort, för sidohändelser
  def slumpa
    return [self.mening(self.text), self.mening("Platsen är #{@scenario.plats.slumpa}")]
  end
  
  # Bara tidsresan som text. Används också av tabell 10
  def text(sort = SORTER.sample)
    return 'gruppen hamnar i en tidsloop och möter sig själva, som gör konstiga saker'                if sort == :slinga
    return "en person från #{@scenario.annan_handelse.tidshopp} har hamnat fel och vill ha hjälp" if sort == :vilse
    inblandad = @scenario.annan_handelse.inblandning
    return "gruppen gör ett tidshopp till #{@scenario.annan_handelse.tidshopp}" + (inblandad.present? ? ", där #{inblandad} också är inblandad" : '')
  end
  
  # Tidsresan som huvuduppgift, berättad som en historia
  def berattelse
    self.ny_berattelse(rand(100) < CHANS_SKURK ? @scenario.skurk.slumpa : nil)
    @ord[:malet] = @scenario.annan_handelse.tidshopp
    sort = SORTER.sample
    return self.historia(self.send(sort) + [self.komplikation(sort == :hopp ? KRANGEL + KRANGEL_HOPP : KRANGEL)])
  end
  
  # Gruppen hamnar i en annan tid
  def hopp
    skurk = self.stycke(["Skurken #{@skurk.name}#{self.skurkens_yrke}, har också hittat dit", '%{Skurkhon} ' + PLANER.sample]) if @skurk
    return [self.stycke([AVFARDER.sample, FRAMME.sample]), skurk, self.stycke(['Gruppen har redan råkat ' + MISSODEN.sample, 'Om det inte ställs till rätta ' + NUTIDEN.sample]),
            self.stycke([HEMVAGAR.sample, '%{Frist} är det för sent att komma hem'])]
  end
  
  # Samma dag börjar om. Det som händer varje dag kommer från tabell 0.2
  def slinga
    skurk = self.stycke([self.skurken, '%{Skurkhon} behöver all tid i världen för att hinna bygga %{sak} av %{material}'] + self.tillhallet) if @skurk
    return [self.stycke([SLINGOR.sample, 'Varje dag händer samma sak', "Det är följande: #{@scenario.handelse_text(@scenario.bihandelse)}"]), self.stycke([DUBBLETTER.sample, MINNS.sample]), skurk,
            self.stycke([UTVAGAR.sample, 'För varje varv glömmer gruppen lite mer, och till slut märker de ingenting alls'])]
  end
  
  # Någon från en annan tid dyker upp
  def vilse
    besokare = self.ny_inblandad("Kommer från #{@ord[:malet]}")
    # Alla texter om besökaren fylls i direkt, innan någon annan person hinner bli den senaste
    ankomst = self.fyll(ANKOMSTER.sample)
    med_sig = self.fyll(MED_SIG.sample)
    saknad  = self.fyll(SAKNAD.sample)
    skurk = self.stycke(["Skurken #{@skurk.name}#{self.skurkens_yrke}, har redan hört talas om besökaren", '%{Skurkhon} ' + JAGAR.sample] + self.tillhallet) if @skurk
    return [self.stycke(["#{self.namn_och_yrke(besokare)} #{ankomst}", med_sig]), self.stycke([saknad, '%{Frist} går det inte längre att ändra på']), skurk, self.stycke([HEMVAGAR_BESOKARE.sample])]
  end
end
