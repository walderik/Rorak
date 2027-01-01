# ruby script/runner 'script/slump/slump.rb'
# En NPC i regel

# Vid sällsynta tillfällen passar dock en karaktär inte in på
#  Omvänd skurk eller någon annan karaktärstyp. I så fall kan GO
#  konstruera en ny, efter det enkla mönster som finns i tabell 1, på
#  sidan 133. Det är bara att fördela HjP och FP, så att totalsumman
#  blir lika med de övriga typerna, och sedan ge typen två grundfärdigheter.
#  Vid fördelningen kan en bra grundregel vara att mer
#  kunniga karaktärstyper har mer FP, medan mer flexibla typer har
#  fler HjP.
#  Vill du ha förslag på andra karaktärstyper så rekommenderar jag
#  kapitel 12 (sidan 99) vilket handlar om olika NPC-typer. Det är
#  lätt att tänka sig några av dessa typer som Frihetskämpe,
#  Komisk person och Stålråtta som karaktärstyper. Alla former av
#  skurkar är dock uteslutna och att spela Galactic Overlord är alltid
#  helt förbjudet.
class Person
  TYPER = %w(människa BEM robot android)
  
  ROBOTAR = %w(städ fiskare brytar hushålls gatuarbetar strids mördar döds byggarbetar nöjes dans fabriksarbetar diplomat soptunne spejar pilot chaufförs översättar predikant
               leksaks meka kompis bästis hisskötare polis armbrytar boxnings symaskins diskmaskins smed smugglar försäljar trädgårdstomte trädgårdsmästar spion räknestickehanterar
               reparatörs lönnmördar livvakts vampyr bensinpumps påklädar betjänts butler nanny domar läkar kirurg scout flygmaskins invasions dykar urverks utomjordisk
               repslagar knypplar diskar vakt hund kanin häst katt kock rörrensar hamnsjåar tavelhängar tråddragar artist konstnärs vägläggare våg zombie plantage toalettpapperhållar
               kompis gjuteri förpackar lärar rektors tränar elektriker dräng författar bud bultar lillebrors tvättstuge antropolog desinfektions tidmätar navigatörs målare
               fixar politiker svets kamera mangel bergsbestigar blodprovs murar publik skräddar gräv kaffebryggar jultomte jurist skruvar fångvaktar vaktmästar kassapparats
               morse gramofon sjukskötar sorterings sekreterar hållafast borrar håltagar stämpel bibliotekarie äventyrar gatsopar soppkokar hammar sovar butler badmästar hovslagar
               ökengrävar soptunne berättar bandspelar soldat sorterings måttbands matlagnings advokat produktprovar grovarbetar dödgrävar böjar byråkrat bagar sockerbagar
               fladdermus personalchefs disco)
               
  FOBITYPER = ['öppna ytor','%{flera_djur}','%{insekter}','%{flera_djur}','trånga utrymmen','hissar','%{fiskar}','skämd mjölk','människor','religion','rymdhjältar','att duscha','mörker','höga ljud',
               'höjder','höga höjder','att flyga','rymden','att kräkas','vilda djur','insekter','att korsa vägar','sprutor','vapen','%{daggdjur}','smärta','att köra bil','att åka rymdraket','att titta uppåt',
               'blåsig vind','män','kvinnor','%{insekter}','%{vaxter}','eld','blixtar','stjärnor','himlen','flöjter','ensamhet','baciller','smitta','att falla','%{urtidsdjur}','kräldjur','åska','%{flera_djur}',
               'gift','sin spegelbild','clowner','%{daggdjur}','%{vaxter}','att slänga saker','uppstoppade %{flera_djur}','inbillad fulhut','fula saker','öde platser','arbete','att rodna','fobier',
               'ljus','knän','att gå över en bro','vatten','att skriva','att tala inför folk','nakenhet','solljus','talet 666','%{daggdjur}','långa ord','sömn','att somna','%{fiskar}','%{insekter}','snabba rörelser',
               'små slutna utrymmen','stormar','sand','snören','maskiner','%{flera_djur}','smuts','döden','döda saker','nyheter','sjukdomar','tandvård','folksamlingar',
               'att höra sitt namn','%{flera_djur}','%{daggdjur}','kroppslukt','kroppsbehåring','allt','starka lukter','fredagen den 13:e','dockor','barn','fattigdom','att svälja',
               'att kvävas','skägg','skolan','%{insekter}','att bli iakttagen','%{insekter}','att bli levande begravd','siffran 4','mörka, djupa vatten','teaterbesök','operationer','att bli fet',
               'färgen gul','djur','robotar','androider']
               
  BROTTSLINGSTYPER = %w{ficktjuv tjuv rånare bankrånare mördare giftmördare styckmördare smugglare kidnappare förfalskare sol-och-vårare}
  
  SAMLA = %w(dock skiv antikvitets bok frimärks fjärils insekts sko tennsoldats virus orkidé staty bil mynt sedel penning militaria konst tennstops granat silver porslins dock medalj 
             bil båt motorcykel flygplans samlar
             rymdhjälte svärd uniform kniv kuriosa fisk kaffe konst staty silversked ädelstens klock fickurs verktygs tändsticksasks tenn mässing smyckes möbel porslinsräv robot 
             BEM kylskåpsmagnets handduks cykel slem amorin souvenir ordspråks gåt)
  
  FLER_ROBOTAR = ['åker runt och säger pip-','liten svart låda-','skadedjursbekämpar','heja på-','göra gladare-','slå larm-','grönsakshackar']
  
  SLAKTINGAR = ['okänd släkting','avlägsen släkting','barnbarn','kusin','tremänning','syssling','pyssling','barnbarnsbarn','tidig släkting','sen släkting','klon','barn','klonbarn']
  
  MANLIGA_SLAKTINGAR = %w(man pappa far styvfar son bror morbror farbror farfar morfar)
  
  KVINNLIGA_SLAKTINGAR = %w(fru mamma mor dotter styvmor syster moster tant faster farmor mormor)
  
  SLAKTEGENSKAPER = %w(elak snäll älskad givmild generös snål tjuvaktig lättglömd elak snäll nära skämtsam lömsk)
  
  RELATIONER = ['God vän med','Bästa vän med','Fiende till','Dödsfiende till','Skolkamrat med','Kusin till','Hatar','Förälskad i','Syssling till']
  
  SLA_SATT = %w(rasande lugnt iskallt överraskande kreativt brutalt sadistiskt)
  
  ONDA_EGENSKAPER = ['Galen','Schizofren','Hungrig','Paranoid','Giftassugen','Matematiker','Var tidigare %{brottsling}','Är %{brottsling}','Sexfixerad','Fanatisk %{samlar}samlare',
                     'Maktgalen','Död','Fult ansikte','Äckligt skratt','Plötsliga raserianfall','Tenderar att straffa alla som säger emot på ett %{satt} sätt','Känd %{samlar}samlare',
                     'Talar på ett %{satt} sätt', 'Gillar att leka katt och råtta med fiender','Tycker om att plåga oskyldiga','Dolda tentakler','Sinne för dramatik','Tränar jaktfalkar',
                     'Estetikmotiverad','Talför (ormstunga)','Äckliga fysiska vanor','Stammar i ilska','Taskig barndom','Hobbypatolog','Älskar tåg','Tycker om att glänsa','Äter rått kött','Ekonom',
                     'Skrytsam','Genomför sina planer på ett %{satt} sätt','Sprängämnesexpert','Älskar explosioner','Röker cigarrer','Har lapp för ögat','Har en guldtand','Pratar gnälligt',
                     'Enormt egocentrisk','Pyroman','Dödade sin mamma','Har käpp','Hatar mutanter','Hatar robotar','Hatar androider','Bor på toppen av ett berg','Bor i en grotta','Girig','Epileptiker',
                     'Bor under havet','Är rik','Bär monokel','Har lång vaxad mustasch','Håller ofta långa tal om sina onda planer','Har förmåga att överleva katastrofer','Har förmågan att kontrollera hjärnor',
                     'Hatar människor','Hatar androider','Vän med en korp','Excentrisk klädsmak','Olja i håret','Blemmor i hyn','Ärr i pannan','Har sur mage','Gör kräkljud','Snyter sig ofta',
                     'Använder ofta sollampa','Äger ett fantastiskt palats','Otroligt rik','Går klädd i gamla slitna kläder','Cyniker','Älskar fällor','Älskar att sätta folk på prov','Sadist','Masochist',
                     'Dödar underhuggare som misslyckas','Ensam','Envis','Klädsnobb','Hälsofanatiker','Tuggar tuggumi','Har hopväxta ögonbryn','Kedjeröker','Har agorafobi','Har en fobi för %{fobi}',
                     'Ädel','Älskar att låta folk vänta','Älskar gåtor','Gör practical jokes mot fiender','Ansikte som liknar en dödskalle','Lögnare','Manipulatör','Nedvärderar andra',
                     'Fascinerad av smärta','Flottigt hår','Vassa armbågar','Bär prydnadssvärd','Lismande','Bjuder på godis vid gott humör','Hatar potatis','Alkoholiserad','Röker opium',
                     'Har en stark säkerhetstjänst','Har kalla händer','Fascist','Luktar sur mjölk','Skatteindrivare','Njuter av andras olycka','Snål',
                     'Stjäl gärna från barn','Sjunger och sjunger falskt','Älskar parader','Har kalla händer','Har lysande ögon','Har hederskodex','Vill rädda världen','Groteskt fet',
                     'Använder ofta %{sak}','Hatar %{enkel_sak}',
                     'Klappar ständigt %{djur} i knät','Spelar orgel mitt i natten','Talar om sig själv i tredje person','Bär mask och tar aldrig av den',
                     'Lämnar alltid %{enkel_sak} som visitkort på brottsplatsen','Blev utskrattad av vetenskapsakademin och skall visa dem allihop',
                     'Vill gifta sig med en rymdprinsessa, vare sig hon vill eller inte','Svär hämnd på %{fiende}','Vill byta ut mänskligheten mot %{bem}',
                     'Bygger ett jättelikt monument av %{material} över sig själv','Lämnar alltid hjältarna ensamma i dödsfällan','Har en stor röd självförstöringsknapp i sitt tillhåll',
                     'Har en dubbelgångare som tar smällarna','Flyr alltid i sista stund genom en lönndörr','Är livrädd för %{flera_djur}','Visar gärna fångar hela sin plan på en karta']
  
  HENCHMAN_EGENSKAPER = ['lojal','hjälpsam','inställsam','inkompetent','sadistisk','småleende','ointelligent','girig','lismande','skjutglad','tystlåten','har ett gnisslande skratt','fnittrar lätt',
                         'hatisk','ganska snäll','sadomasochist','masochist','oskicklig','luktar illa','mutbar','oförmögen att följa order','oduglig','stabil','överskattar sin förmåga',
                         'illojal','solidarisk','trofast','kamratlig','spelat vänlig','tillgiven','schysst','trogen','trofast','renhårig','plikttrogen','yrkeskriminell','Har en fobi för %{fobi}',
                         'sadist','plågoande','plågare','pennalist','elaking','grym','pinoande','fjäskande','krypande','sliskig','oljig','hal','honungslen','insmickrande','krypande',
                         'krälande','svär mycket','smickrande','svansande','servil']
      
  
  attr_accessor :name, :relation, :magi, :skp, :typ, :ras, :alignment, :ond_religion, :attributes, :sidekicks, :boplatser, :skills, :yrke, :tillhall
  
  def initialize(options)
    options ||= Hash.new
    default_options = {:is_man => (rand(100) < 60), :typ => nil, :is_ond => (rand(100) < 40), :har_relation => (rand(100) < 10),
                       :ar_magiker => (rand(100) < 5), :ar_rymdskurk => (rand(100) < 10),
                       :skp_bonus => 0, :name => nil, :attributes => [], :stubb => false, :level => 1}
    @options = default_options.merge options
    @scenario = @options[:scenario]
    
    @sidekicks = Array.new
    @boplatser = Array.new
    @skills    = Hash.new
    @level = @options[:level]
    
    @options[:is_ond] = true if @options[:ar_rymdskurk]
    
    @attributes = (options[:attributes] || Array.new) #if options[:attributes] != false
    
    @options[:is_man] = Person.man_efter_yrke(@options[:yrke]) if @options[:yrke].present? && !Person.man_efter_yrke(@options[:yrke]).nil?
    ledare = @options[:ar_rymdskurk]
    @name = @options[:name] || "#{(@options[:is_man] ? RandomName.boy(ledare) : RandomName.girl(ledare))} #{RandomName.last}"
    
    @typ = Tabell.stor(@options[:typ]) if @options[:typ].present?
    @typ ||= self.typ_efter_yrke(@options[:yrke]) || self.get_typ
    @yrke = Tabell.stor(@options[:yrke]) if @options[:yrke].present?
    
    unless options[:stubb]
      @level += rand(10) if self.is_a?(Monster)
      @relation = self.relation if @options[:har_relation]
    
      @skp = @options[:is_ond] ? self.get_skp(@options[:ar_rymdskurk]) : -self.get_skp(false)
      @skp += self.get_skp(false) if @typ =~ /\bandroid\b/i && @skp > 0 # Alla vet att androider är extra onda
      @skp += @options[:skp_bonus].to_i
      @options[:is_ond] = false if @skp < 0 && @options[:is_ond]
      
      # Dyrkar man en ond gud får man lite bonus-ondska
      if @options[:is_ond] && (rand(100) < 5)
        @ond_religion = 'Dyrkar fanatiskt ' + @scenario.overnaturligt.ond_gud 
        matchdata = @ond_religion.match(/\+(\d+) (skp)/i)
        div = @options[:ar_rymdskurk] ? 40 : 100
        @skp += (matchdata[1].to_i/div).to_i if matchdata.present? && matchdata[1].present?
        @attributes << @ond_religion
      end
      
      @alignment = @options[:is_ond] ? 'ond' : Bem.livsaskadning(@scenario, true,false)
      if @alignment == 'ond'
        @skp = -@skp if @skp < 0         # kolla att onda har skurkpoäng
      elsif @alignment ==  'neutral'
        @skp = 0
      else
        @skp = (@skp/3).to_i if @skp < 0 # För alla tveksamt goda
      end
      
      @magi = @scenario.magi.slumpa(false) if @options[:ar_magiker] || (@options[:is_ond] && (rand(100)<5))
      @attributes << 'Kan ' + @magi if @magi.present?
      @attributes << "Kan PSI-kraften '#{@scenario.psi.slumpa}'" if rand(100) < 4 || (@options[:ar_rymdskurk] && (rand(100)<25) && !@typ.include?('robot'))
      if @skp > 0 || @options[:is_ond] || (rand(100)<10 && ['känslosam','neutral','irrelevant'].include?(@alignment))
        @attributes << self.ond_egenskap
      end
      @level += rand((@skp/2).abs).to_i
      if @options[:ar_rymdskurk]
        @level += rand(3) + rand(3)
        (rand(3)+1).times do 
          @attributes << self.ond_egenskap
        end
      end
    end
    # Extra onda egenskaper för vissa skurktyper
    @options[:onda_egenskaper].to_i.times do
      @attributes << self.ond_egenskap
    end
    # Robotar och androider kan göra sådant som människor inte kan
    @no_skills = !@options[:stubb] && self.robot_eller_android? ? @scenario.ofardighet.slumpa(self.robottyp, (@typ =~ /\bandroid\b/i).present?) : Array.new
    @tillhall = @options[:tillhall]
    # Ta sist reda på var personen bor, om ens känt
    @boplatser << @options[:boplats] if  @options[:boplats].present?
    while rand(100) < 25 && @boplatser.length < 3
      somewhere = nil
      somewhere   = @scenario.plats.mytisk_plats if rand(100)<2
      somewhere ||= @scenario.plats.slumpa       if rand(100)<50
      somewhere ||= RandomName.stad              if rand(100)<15
      somewhere ||= @scenario.plats.land_el_planet # Anropa bara den här metoden en gång för den kan skapa en ny planet i ett anrop
      @boplatser << somewhere
    end
    # Skapa sidekicks. Först bara onda till en Rymdskurk
    if @options[:ar_rymdskurk]
      rand(5).times do
        @sidekicks << self.sidekick(@options[:is_ond])
      end
    end
  end
  
  # Alla uppgifter om personen som färdiga rader. Hejdukar skrivs indragna och får därför mindre bredd
  def to_a(bredd = Utskrift::RADBREDD)
    out = Utskrift.namn(@name)
#    out.concat Utskrift.falt('Rymdskurk?', (@options[:ar_rymdskurk] ? "JA" : "NEJ"), bredd)
    out.concat Utskrift.falt('Kön',         (@options[:is_man] ? "Man" : "Kvinna"), bredd)
    out.concat Utskrift.falt('Relation',    [han_hon.capitalize, 'är', @relation].join(' '), bredd) if @relation.present?
    out.concat Utskrift.falt('Typ',         @typ, bredd)
    out.concat Utskrift.falt('Nivå',        @level, bredd) if @level > 0
    out.concat Utskrift.falt('Yrke',        @yrke, bredd)
    out.concat Utskrift.falt('Ond/God',     @alignment, bredd)
    out.concat Utskrift.falt('Skurkpoäng',  @skp, bredd)  if @skp > 0
    out.concat Utskrift.falt('Hjältepoäng', -@skp, bredd) if @skp < 0
    out.concat Utskrift.falt('Tillhåll',    @tillhall, bredd)
    if @boplatser.length > 1
      out.concat Utskrift.lista('Bor',      @boplatser, bredd)
    else
      out.concat Utskrift.falt('Bor',       @boplatser.first, bredd)
    end
#    out << ' - MONSTER' if self.is_a?(Monster)
    out.concat Utskrift.lista('Ofärdigheter', self.ofardigheter, bredd)
    out.concat Utskrift.lista('Information', self.attributes.uniq, bredd)
    if self.sidekicks.present?
      out << ''
      out << '  ' + (@skp > 0 ? 'Hantlangare:' : 'Medhjälpare:')
      self.sidekicks.each do |sidekick|
        out << ''
        out.concat Utskrift.dra_in(sidekick.to_a(bredd - 4), 4)
      end
    end
    return out
  end
  
  # Typen som den ser ut inne i en mening, utan skurkpoäng
  def typ_text
    text = @options[:typ] || @typ.sub(/\A./){|c| c.downcase}
    return text.sub(/ \(\+\d+ SkP\)/i, '')
  end
  
  def to_s
    return self.to_a.join("\n")
  end
  
  # Tabell 11.3 - Skurkstyrka
  # Tabell 12.3 - Rymdskurk - styrka
  def Person.get_skp(ar_rymdskurk=false)
    rnd = rand(100)
    unless ar_rymdskurk
      return 4 if rnd < 10
      return 6 if rnd < 25
      return 8 if rnd < 35
      return 12 if rnd < 60
      return 14 if rnd < 80
      return 16 if rnd < 90
      return 18 if rnd < 95
      return 20 if rnd < 98
      return 25 
    end
    return Person.get_skp(false) if rnd < 10
    return 18 if rnd < 40
    return 20 if rnd < 60
    return 25 if rnd < 80
    return 30 if rnd < 90
    return 40 if rnd < 95
    return 70 if rnd < 98
    return 101 + rand(100)
  end
  
  def get_skp(ar_rymdskurk=false)
    return Person.get_skp(ar_rymdskurk)
  end
  
  def get_typ
#    return 'människa' if rand(100) < 80
    typ = Person::TYPER.sample.capitalize
    if typ == 'Bem'
      @ras = @scenario.random_ras(nil, false)
      typ << (' - ' + @ras.name)
      return typ
    elsif typ == 'Robot'
      robots = Person::ROBOTAR + FLER_ROBOTAR
      robot_typ = robots.sample.capitalize + 'robot'
      typ << (' - ' + robot_typ)
      @yrke = robot_typ
    elsif typ == 'Människa' || typ == 'Android'
      @yrke = (rand(100) < 20) ? @scenario.upptackt.vetenskapsman.sub(/\A./){|c| c.upcase} : self.vanligt_yrke(typ)
    end
    return typ
  end
  
  
  # Den som är till exempel kockrobot eller förklädd android till yrket skall också vara det
  def typ_efter_yrke(yrke)
    return 'Android' if yrke =~ /\A(\S+ )?android\b/i
    return "Robot - #{$1.capitalize}" if yrke =~ /\A(?:\S+ )?(\S+robot)(?=\z|,| som )/i
    return nil
  end
  
  def robot_eller_android?
    return (@typ =~ /\b(robot|android)\b/i).present?
  end
  
  # Bara robotar, androider och BeM:ar har ofärdigheter. En BeM har samma som resten av sin ras
  def ofardigheter
    ras = @ras || @scenario.raser[@typ[/\Abem - (.+)\z/i, 1]]
    return ras.present? ? ras.no_skills : @no_skills
  end
  
  # Vilken sorts robot det är, till exempel 'kock'. Står i typen eller i yrket
  def robottyp
    [@typ.sub(/\A.*\brobot - /i, ''), @yrke.to_s.sub(/\A(galen|besatt) /i, '')].each do |text|
      typ = text.downcase[/\A(.+)robot\b/, 1]
      return typ if typ.present? && @scenario.ofardighet.efter_robottyp(typ).present?
    end
    return nil
  end
  
  KVINNOYRKEN = /\b(hemmafru|flygvärdinna|rymdprinsessa|guvernant|dotter|kvinna|väninna|översteprästinna)\b/i
  
  MANSYRKEN   = /\b(pojke|fiskargubbe|adelsman|konung)\b/i
  
  # Är det en man? Blir nil när yrket passar vem som helst. Det är bara huvudordet som räknas, inte 'släkting till en rymdprinsessa'
  def Person.man_efter_yrke(yrke)
    huvudord = yrke.sub(/\A(kleptoman|voyeur|vanlig människa)(:| \() ?/i, '').split(/ \(|, | (?:som|från|med|av|till|åt|på|i|för|över) /).first.to_s
    return false if huvudord =~ KVINNOYRKEN
    return true  if huvudord =~ MANSYRKEN
    return nil
  end
  
  # Yrke från tabell 5.2 för en människa eller android. Slår om när resultatet är en annan sorts varelse
  def vanligt_yrke(typ)
    yrke = @scenario.upptackt.persontyp
    while yrke =~ /\A(stum )?(djur \(|övernaturlig varelse|avkomma till ett monster|besökare av rasen|\S+robot\z)/ || (typ == 'Människa' && yrke =~ /android\z/) || Person.man_efter_yrke(yrke) == !@options[:is_man]
      yrke = @scenario.upptackt.persontyp
    end
    return Tabell.stor(yrke)
  end
  
  # Skurkens tillhåll som en mening. Några tillhåll börjar med en preposition: 'under en sjö', 'tillsammans med ...'
  def tillhallet
    return (@tillhall =~ /\A(under|bakom|tillsammans|i|på|som) / ? 'Skurken gömmer sig ' : 'Skurkens tillhåll är ') + @tillhall
  end
  
  def han_hon
    return @options[:is_man] ? 'han' : 'hon'
  end
  
  def manlig_kvinnlig
    return @options[:is_man] ? 'manlig' : 'kvinnlig'
  end
  
  def relation
    is = ["bästa vän till någon i gruppen", "nära vän till någon i gruppen", "#{manlig_kvinnlig} vän till gruppen", "#{slakting} till någon i gruppen", 
          "#{slakting} till gruppens ledare", "#{slakting} till någon i gruppen", "#{slakting} till en #{manlig_kvinnlig} vän till någon i gruppen"]
    return is.sample
  end
  
  def slakting
    # Lägg till en bunt förändringar av SKP
    relative = SLAKTINGAR.dup
    if @options[:is_man]
      relative.concat MANLIGA_SLAKTINGAR
    else
      relative.concat KVINNLIGA_SLAKTINGAR
    end
    title = relative.sample
    if rand(100) < 10
      title = Tabell.med_adjektiv(@alignment, title) if ['ond','god','neutral'].include?(@alignment)
    elsif rand(100) < 10
      title = Tabell.med_adjektiv(SLAKTEGENSKAPER.sample, title)
    end
    if rand(100) < 10
      title = Tabell.med_adjektiv(['falsk', 'ingift', 'adopterad', 'extra', 'försvunnen och dödförklarad'].sample, title)
    end
    return title
  end
  
  # Tabell 25 - Ond Egenskap
  def ond_egenskap
#    32 Eg. övernaturlig [Tab. 9.1]
#    39 Annan egenskap [Tab. 20.6]
#    46 Hatar... [Tab. 1.2]

    rnd = rand(120)
    return "Spelar #{@scenario.musik.slumpa}"            if rnd < 1
    return "Till hälften #{@scenario.djur.slumpa(true)}" if rnd < 2
    if rnd < 3
      if @options[:ar_magiker]
        return "Galen magiker"
      else
        @options[:ar_magiker] = true
        return "Galen magiker med " + @scenario.magi.slumpa(false)
      end
    end
    return "Patriot från #{@scenario.plats.land}"                     if rnd < 4
    return "I hemlighet från #{@scenario.plats.mytisk_plats}"    if rnd < 5
    return "Gjord av #{@scenario.rymdraket.material_hard}"       if rnd < 6
    return "Har #{Tabell.en(@scenario.djur.slumpa(true))} som husdjur"   if rnd < 7
    return "Förknippas med #{@scenario.rymdraket.material_hard}" if rnd < 8
    return "Hatar #{@scenario.djur.slumpa(false)}"               if rnd < 9
    if rnd < 10
      min_ras = @ras.name if @ras.present?
      return "Hatar BeM av rasen #{@scenario.random_ras(min_ras, false).name}"
    end
    if rnd < 11
      planet = @scenario.random_planet
      planet.attributes << "Ägs av #{self.name}"
      return "Äger planeten #{planet.name}" 
    end
    return "Vill förgöra #{@scenario.plats.land}"             if rnd < 12
    return "Plågade #{@scenario.djur.slumpa(false)} som barn" if rnd < 13
    if rnd < 14
      planet = @scenario.random_planet
      planet.attributes << "Styrs i hemlighet av #{self.name}"
      return "Styr i hemlighet planeten #{planet.name}" 
    end
    return "Kan PSI-kraften '#{@scenario.psi.slumpa}'"         if rnd < 15
    return "Bryter på en dialekt från #{@scenario.plats.land}" if rnd < 16
    return "Har tidigare härjat i #{RandomName.stad}"          if rnd < 17
    return "Fanatisk utövare av #{@scenario.idrott.slumpa}"     if rnd < 18
    if rnd < 20
      relation = RELATIONER.sample
      person = @scenario.random_person(nil, self.name)
      person.attributes << "#{relation} #{self.name}"
      return "#{relation} #{person.name}"
    end
    return "Kan #{@scenario.mutation.mutationsperiod} #{@scenario.mutation.slumpa}" if rnd < 22
    if rnd < 24
      slakt_type = self.slakting
      period, mutation = @scenario.mutation.mutationsperiod, @scenario.mutation.slumpa
      mut = "Kan #{period} #{mutation}"
      slakt = "#{slakt_type} till #{self.name}"
      pers = @scenario.random_person(nil, self.name, {:scenario => @scenario, :is_ond => ((rand(100)<50)?true:nil), :typ => @typ, :attributes => [mut,slakt]})
      return "Har #{Tabell.en(slakt_type)} (#{pers.name}) som #{period} kan #{mutation}"
    end
    return "Har #{@scenario.mutation.kroppsdel} av #{@scenario.rymdraket.material_hard}" if rnd < 25
    return "Har ruttnande #{@scenario.mutation.kroppsdel}"                       if rnd < 26
    
    return "General över #{@scenario.soldater.slumpa}"                             if rnd < 27
    return "Äger en hemlig trupp (#{rand(100)+1} st) som används vid personlig fara: #{@scenario.soldater.slumpa}" if rnd < 28
    return "Har #{@scenario.bioniskt.slumpa}"                                      if rnd < 29
    return "Galen och fanatisk #{@scenario.upptackt.vetenskapsman}"                if rnd < 30
    return "Hatar #{@scenario.sak.slumpa(false)}"                                  if rnd < 31
    return "Samlar på allt som liknar #{@scenario.sak.slumpa(false)}"              if rnd < 32
    return "Verktygsmördare (använder #{@scenario.sak.verktyg(false)})"            if rnd < 33
    return "Amatörforskare (#{@scenario.upptackt.vetenskapsman})"                  if rnd < 34
    return "Har också en annan brottskarriär (#{@scenario.skurk.skurktyp[:yrke]})" if rnd < 35
    if rnd < 36
      skurk = @scenario.skurk.slumpa(:attributes => ["Skurkaktig medhjälpare till #{self.name}"])
      return "Har en skurkaktig medhjälpare (#{skurk.name})"
    end
    if rnd < 37
      skurk = @scenario.skurk.slumpa(:attributes => ["Släkt med #{self.name}"])
      return "Har en skurkaktig släkting (#{skurk.name})"
    end
    return "Har mördat en släkting (#{self.slakting})"                                     if rnd < 38
    return "Har mördat #{Tabell.en(@scenario.upptackt.persontyp)}"                                 if rnd < 39
    return "Har en slav (#{@scenario.upptackt.persontyp})"                                 if rnd < 40
    return "Hatar alla som är #{@scenario.krig.parttyp}"                                   if rnd < 41
    return "Förvarar ett kidnappningsoffer i sin källare: #{@scenario.offer.offer_tabell}" if rnd < 42
    return "Döljer en hemlighet: #{@scenario.upptackt.text}"                               if rnd < 43
    return "Planerar en katastrof: #{@scenario.naturkatastrof.katastroftyp}"               if rnd < 44
    
    # Välj egenskapen först, så att det bara slås på de tabeller som just den behöver
    return ONDA_EGENSKAPER.sample.gsub(/%\{(\w+)\}/){ self.ond_detalj($1.to_sym) }
  end
  
  # Något att vara rädd för
  def fobi
    return @scenario.fyll_luckor(FOBITYPER.sample)
  end
  
  # Slå fram det som skall stå i en lucka i ONDA_EGENSKAPER
  def ond_detalj(lucka)
    case lucka
    when :brottsling then return BROTTSLINGSTYPER.sample
    when :samlar     then return SAMLA.sample
    when :satt       then return SLA_SATT.sample
    when :fobi       then return self.fobi
    when :sak        then return @scenario.sak.slumpa
    when :enkel_sak  then return @scenario.sak.slumpa(false)
    when :djur       then return Tabell.en(@scenario.djur.slumpa(true))
    when :flera_djur then return @scenario.djur.slumpa(false)
    when :material   then return @scenario.rymdraket.material_hard
    when :bem        then return "BeM av rasen #{@scenario.random_ras((@ras.name if @ras.present?), false).name}"
    when :fiende
      roll   = @scenario.upptackt.persontyp
      person = @scenario.ny_person(:yrke => roll, :is_ond => false, :ar_rymdskurk => false)
      person.attributes << "#{self.name} har svurit att hämnas på #{person.han_hon == 'han' ? 'honom' : 'henne'}"
      return "#{person.name} (#{roll})"
    end
  end
  
  def sidekick(ond)
    henchman_egenskaper = Tabell.fyll(HENCHMAN_EGENSKAPER, :fobi => self.fobi)
    henchman_egenskaper.concat BROTTSLINGSTYPER
    options = {:scenario => @scenario, :is_ond => ((rand(100)<95)?true:nil), :typ => ((rand(100)<60) ? @typ : nil), :ar_rymdskurk => false, :attributes => [henchman_egenskaper.sample]}
    if rand(100) < 95
      return Person.new(options)
    end
     return Monster.overnat_varelse(options)
  end
 
  # 'HållfasthetsPoäng hanteras separat, eftersom dom är speciella.
  # Se X ut behöver också lite speciell hantering, så jag väntar med den.
  SKILLS =  ['Analysera','Använda Räknesticka','Astrogation','Atom och strålvapen','Balansera','Bildsinne','Brottas','Brygga','Bryta','Bygga','Dansa','Ducka','Exo-Biologi','Fånga',
             'Förföra','Genteknik','Gömma sig','Göra Evighetsmaskin','Handha och köra maskiner','Hitta saker','Hoppa','Hyperrymd','Hypnotisera','Kasta','Kemi','Klättra',
             'Komma ihåg','Koncentration','Kroppsarbete','Köpkunskap','Laga mat','Ledarskap','Lukta','Lyfta','Lönnmörda','Maskera','Meka','Metafysik','Militära färdigheter',
             'Musikalitet','Ockult','Orgel','Pilla','Pilot','Raketpilot','Reflexer','Rida','Robotlära','Rymdkrigskanon','Se bra ut','Simma','Sjukvård','Skjuta','Skrika',
             'Slå','Smyga','Spela','Springa','Spränga','Spåra','Stjäla','Tala snabbt','Trixa','Uppfinna','Veta']
             
 
  # Bems, robotar och androider kan ha ofärdigheter. Robotar och androider betalar dock dubbelt för dom
  # Sätt vilka och hur mycket av dom som den här personen har
  # En god person har totalt 18 poäng som nybörjare. 
  #  Karaktärstyp  : HjP : Fp : Max HjP : Fasta Färdigheter : Ofärd Kostn
  #  Duktig Pojke  : 14 4 30 Pilla, Klättra -----
  #  Fin Flicka    : 14 4 30 Se bra ut, Laga Mat -----
  #  Rymdhjälte    : 10 8 25* Skjuta, Raketpilot -----
  #  Rymdprinsessa : 10 8 25* Skrika, Förföra -----
  #  Omvänd Skurk  : 8 10 12 Skjuta, Smyga -----
  #  Vetenskapare  : 6 12 10 Analys, Uppfinna -----
  #  Forskare      : 6 12 10 Analys, Räknesticka -----
  #  BeM           : 11 9 20 Inga Fasta 1
  #  Robotar       : 1 16 5 Pansar, Komma ihåg 2
  #  Androider     : 1 17 5 Veta, Reflexer 2
  #
  #  Alla får också gratis 1 i Springa och 3 i HållfasthetsPoäng (mfl).

  def set_skills
    # Färdigheterna sparas i hashen @skills
    
  end
end
