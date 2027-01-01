# Skattjakt. Bygger på raderna om den heliga Graalen och Agharta i tabell 10
#
# Egna luckor, förutom de i Berattelse#detalj:
#   %{skatten}    Det som alla letar efter
#   %{mutera}     Det som skatten ger kraft att göra, från tabell 21
#   %{gatan}      En gåta med svaret inom parentes, så att spelledaren vet
class Skattjakt < Berattelse
  # Vad som är försvunnet
  SKATTER = ['den heliga Graalen','den hemliga platsen Agharta','de vises sten','kung Salomos tofflor','världens första räknesticka','%{antal} kistor med %{material}','en staty av %{djur} i massiv %{material}','det enda exemplaret av De dödas bok, del två','nyckeln till %{mytisk_plats}','receptet på evig ungdom',
             'kronan som en gång bars av kejsaren över %{land}','ett svärd av %{material} som smiddes av %{gud}','en flaska %{vatska} från tidens början','notbladet till den första %{musik} som någonsin spelades','ett ägg som ingen vet vad som skall kläckas ur','den tappade tummen från %{gud}','elektronhjärnan som vet allt',
             'kartan som visar alla andra skatter','Den Stora Ostkupan av %{material}','%{sak} som en gång tillhörde %{gud}']
  
  # Hur gruppen får upp spåret
  SPAREN = ['%{Personen} vacklar in genom dörren, sticker till gruppen en halv karta och viskar: "Hitta %{skatten}!" Sedan hörs bara snarkningar','På en auktion köper gruppen %{mobel} för nästan inga pengar alls. I ett lönnfack ligger en karta, och den visar vägen till %{skatten}',
            'Ett museum erbjuder gruppen en förmögenhet om de hittar %{skatten}. De förra som försökte har inte hört av sig','Gruppen ärver en dagbok av en äventyrare. Alla sidor handlar om %{skatten}, och den sista är avbiten','En papegoja landar på räcket och upprepar samma sak om och om igen: "%{Skatten}! Tre steg åt norr!"',
            'På botten av en tekopp finns ett mönster. Enligt %{nagon} är det en karta till %{skatten}','Ett flygblad delas ut på torget: "Stor skattjakt i dag! Första pris: %{skatten}". Arrangören är försvunnen']
  
  LEGENDER = ['Enligt legenden kan den som äger skatten %{mutera}','Enligt legenden får den som äger skatten PSI-kraften %{psi}','Enligt legenden kan den som äger skatten tala med de döda, men de döda är inte särskilt intresserade','Skatten sägs sända ut %{stralar} varje natt','Enligt legenden blir den som äger skatten härskare över %{land}, vare sig man vill eller inte',
              'Enligt legenden blir den som äger skatten oslagbar i %{idrott}','Enligt legenden är skatten förbannad, och %{antal} ägare har redan förvandlats till %{flera_djur}','Ingen vet längre vad skatten är bra för, men alla är överens om att den är mycket viktig']
  
  # Vad som väntar vid varje stopp på vägen. Texten 'Där ...'
  PROV = ['sitter %{personen} och släpper bara förbi den som vinner i %{idrott}','är en gåta huggen i %{material}: %{gatan}','ställer en staty en fråga till alla som går förbi: %{gatan}','vaktar %{monster}, som har tråkigt och gärna vill prata','är golvet täckt av %{flera_djur}','måste någon dricka ett stort glas med %{vatska}',
          'ligger nästa ledtråd i magen på %{djur}','finns tre dörrar, och bakom två av dem väntar %{soldater}','går det bara att komma vidare medan någon spelar %{musik}','är allt upp och ner, även tyngdkraften','har någon byggt ett varuhus ovanpå ledtråden','måste alla gå baklänges, annars utlöses en fälla med %{stralar}',
          'hänger en skylt: "Lämna det käraste ni har". Den menar allvar','bor en eremit som vet vägen, men som har lovat att vara tyst i %{antal} år']
  
  GATOR = ['"Vad blir våtare ju mer det torkar?" (En handduk)','"Vad är fullt av hål, men håller ändå vatten?" (En tvättsvamp)','"Vad blir större ju mer man tar bort?" (Ett hål)','"Vad har en hals men inget huvud?" (En flaska)','"Vem talar alla språk utan att ha lärt sig något?" (Ekot)','"Vad tillhör dig, men används mest av andra?" (Ditt namn)',
           '"Vad går och går men kommer aldrig till dörren?" (En klocka)','"Vad kan man aldrig äta till frukost?" (Middag)','"Vad måste krossas innan det kan användas?" (Ett ägg)','"Vad kommer alltid, men är aldrig här i dag?" (Morgondagen)','"Vad går sönder så fort man nämner det?" (Tystnaden)',
           '"Vad har städer men inga hus, och floder men inget vatten?" (En karta)','"Vad är lätt som en fjäder, men går ändå inte att hålla i mer än några minuter?" (Andan)']
  
  # Skurken som letar efter samma sak. Texten 'Hon ...'
  FORSPRANG = ['har den andra halvan av kartan','ligger ett steg före och har redan förstört en av ledtrådarna','följer efter gruppen i smyg och låter dem göra allt arbete','har grävt %{antal} hål på fel ställen och blir argare för varje dag','har lagt ut falska ledtrådar, och de är bättre skrivna än de riktiga','erbjuder gruppen att dela lika, och ljuger',
               'har hyrt %{soldater} för att bära hem skatten','letar utklädd till %{nagon} och ställer alldeles för många frågor']
  
  VILL_HA = ['vill smälta ner skatten till %{sak}','vill ge skatten till %{gud} i utbyte mot evigt liv','behöver skatten till ett vapen som skjuter %{stralar}','vill bara ha skatten för att ingen annan skall få den','lovade skatten till sin mor i födelsedagspresent','vill sälja skatten till högstbjudande %{var}']
  
  # Vad som egentligen väntar i slutet
  SANNINGAR = ['Skatten är precis så mäktig som legenden säger, och det är det som är problemet','I kistan ligger bara en lapp: "Jag kom först". Den är undertecknad av %{personen}','Skatten är levande och vill inte bli hittad','Skatten är en förfalskning. Den riktiga har hela tiden funnits hos den som gav gruppen uppdraget',
               'Skatten är äkta, men så stor att den inte går att flytta','Skatten är locket på något som absolut inte borde släppas ut','Skatten är en biljett till nästa skattjakt','Skatten är fantastisk, men den som rör vid den måste vakta den i %{antal} år']
  
  TIDSGRANS = ['Ingången öppnas bara en enda gång, och det är %{frist}','%{Frist} hinner skurken fram','%{Frist} störtar hela platsen samman','%{Frist} löper förbannelsen ut, och då blir skatten till damm']
  
  KRANGEL = ['Kartan är ritad upp och ner','Kartan är ritad i osynligt bläck, och det syns bara om man häller %{vatska} på det','Skatten har en ägare, och det är %{personen}','Någon i gruppen har burit på den sista ledtråden hela livet utan att veta om det','En hel turistgrupp från %{land} följer samma karta','Kartan är %{antal} hundra år gammal, och allt har bytt namn sedan dess',
             'Skatten flyttar på sig varje natt','Den som hittar skatten måste betala skatt på den, och skattmasen heter %{personen}','En av ledtrådarna är stulen och finns nu på ett museum %{var}','De som gömde skatten ville att den skulle hittas av någon helt annan','Skattjakten är ett prov, och någon sitter och sätter betyg']
  
  # Kort, för sidohändelser
  def slumpa
    self.ny_berattelse
    return [self.stycke([self.text, 'Platsen är %{plats}', LEGENDER.sample])]
  end
  
  # Bara skattjakten som text
  def text
    return "en jakt på #{self.fyll(SKATTER.sample)}"
  end
  
  # Skattjakten som huvuduppgift, berättad som en historia
  def berattelse
    self.ny_berattelse(@scenario.skurk.slumpa)
    @ord[:skatten] = self.fyll(SKATTER.sample)
    # Vid skatten finns inga fler ledtrådar och ingen väg vidare
    sista = PROV.reject{|text| text =~ /ledtråd|vidare|vägen/}.sample
    prov  = ((PROV - [sista]).sample(2) + [sista]).map{|text| 'Där ' + text}
    return self.historia([self.stycke([SPAREN.sample, LEGENDER.sample]),
                          self.stycke(['Kartan leder först till %{plats}', prov[0], 'Nästa ledtråd pekar mot %{plats}', prov[1]]), self.stycke(['Själva skatten är gömd på den tredje platsen: %{plats}', prov[2], SANNINGAR.sample]),
                          self.stycke(["Den som också letar är skurken #{@skurk.name}#{self.skurkens_yrke}", '%{Skurkhon} ' + FORSPRANG.sample, '%{Skurkhon} ' + VILL_HA.sample] + self.tillhallet + [TIDSGRANS.sample]), self.komplikation(KRANGEL)])
  end
  
  # Luckorna som bara finns här
  def detalj(lucka)
    return GATOR.sample               if lucka == :gatan
    return @scenario.mutation.mutera if lucka == :mutera
    return super(lucka)
  end
end
