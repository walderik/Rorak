# ruby script/runner 'script/slump/slump.rb'

class Scenario
  require 'script/slump/tabell'
  require 'script/slump/berattelse'
  require 'script/slump/offer'
  require 'script/slump/kidnappning'
  require 'script/slump/invasion'
  require 'script/slump/krig'
  require 'script/slump/naturkatastrof'
  require 'script/slump/upptackt'
  require 'script/slump/brott'
  require 'script/slump/sidobrott'
  require 'script/slump/falla'
  require 'script/slump/olycka'
  require 'script/slump/overnaturligt'
  require 'script/slump/annan_handelse'
  require 'script/slump/tidsresa'
  require 'script/slump/skattjakt'
  require 'script/slump/rattegang'
  require 'script/slump/skurk'
  require 'script/slump/rymdskurk'
  require 'script/slump/rymdraket'
  require 'script/slump/magi'
  require 'script/slump/bioniskt'
  require 'script/slump/djur'
  require 'script/slump/sak'
  require 'script/slump/musik'
  require 'script/slump/soldater'
  require 'script/slump/mutation'
  require 'script/slump/idrott'
  require 'script/slump/psi'
  require 'script/slump/plats'
  require 'script/slump/stralar'
  require 'script/slump/vaxt'
  require 'script/slump/vittne'
  require 'script/slump/ofardighet'
  
  require 'script/slump/utskrift'
  require 'script/slump/random_name'
  require 'script/slump/bem'
  require 'script/slump/planet'
  require 'script/slump/himlakropp'
  require 'script/slump/person'
  require 'script/slump/monster'
  
  # Var tabellerna i boken finns
  #  0  Scenario       här nedanför, och utskriften i utskrift.rb
  #  1  Offer          offer.rb           1.1 Släkting i person.rb, 1.3 Ledare
  #  2  Invasion       invasion.rb
  #  3  Krig           krig.rb            3.1 Antal parter, 3.2.1 Raser och folk, 3.2.2 Parttyp, 3.2.3 Krigsmateriel, 3.3 Orsak, 3.4 Antal sidor
  #  4  Naturkatastrof naturkatastrof.rb  4.1 Katastroftyp, 4.1.1 Universums slut, 4.1.2 Massoffer, 4.2 Eländesanledning
  #  5  Upptäckter     upptackt.rb        5.1 Vetenskapsman, 5.2 Persontyp, 5.3 Reaktion
  #  6  Brott          brott.rb           6.1 Annat mål
  #  7  Fälla          falla.rb           7.1 Klassisk fälla
  #  8  Olycka         olycka.rb          8.1 Funktionsprincip, 8.2 Skala, 8.3 Drabbat område, 8.4 Orsak, 8.5 Drabbad
  #  9  Övernaturligt  overnaturligt.rb   9.1 Varelser i monster.rb, 9.2 Ond gud
  #  10 Annan händelse annan_handelse.rb  10.1 Situation, 10.2 Känslor, 10.3 Påstående, 10.4 Tidshopp, 10.5 Livets mening
  #  11 Skurk          skurk.rb           11.1 Skurktyp, 11.2 Tillhåll, 11.3 Styrka i person.rb
  #  12 Rymdskurk      rymdskurk.rb       12.1 Yrke, 12.2 Högkvarter, 12.3 Styrka i person.rb
  #  13 Rymdraket      rymdraket.rb       13.1 Framdrivning, 13.2 Ålder, 13.3 Attribut, 13.3.1 Hårt material, 13.3.2 Vätska, 20.1 Storlek
  #  14 Magi           magi.rb
  #  15 Bioniska saker bioniskt.rb
  #  16 Djur           djur.rb            16.1 Däggdjur, 16.2 Urtidsdjur, 16.3 Insekter
  #  17 Sak            sak.rb             17.1 Möbel, 17.2 Verktyg
  #  18 Musik          musik.rb
  #  19 Soldater       soldater.rb        19.1 Flottor
  #  20 BeM            bem.rb             20.3 Estetik, 20.8 Livsåskådning
  #  21 Mutation       mutation.rb        21.1 Kroppsdelar, 21.2 Hållbarhet
  #  22 Idrott         idrott.rb          22.1 Cricket, 22.2 Fotboll, 22.3 Skidsporter
  #  23 Planet         planet.rb          23.4 Vilken planet (egen)
  #  24 Himlakropp     himlakropp.rb
  #  25 Ond egenskap   person.rb
  #  26 PSI            psi.rb
  #  27 Plats          plats.rb           27.1 Land, 27.2 Historienivå, 27.3 Mystiskt land, 27.4 Land eller planet, och var något ligger
  #  28 Strålar        stralar.rb
  #  -  Ofärdigheter   ofardighet.rb      För robotar och androider. BeM:ar har sina i bem.rb
  #  -  Växter         vaxt.rb            Egen tabell
  #  -  Vittnen        vittne.rb          Egen tabell, används av 1 Kidnappning, 6 Brott och 9 Övernaturligt
  #  -  Kidnappning    kidnappning.rb     Kidnappningen som huvuduppgift. Offret kommer från tabell 1 i offer.rb
  #  -  Sidobrott      sidobrott.rb       Det som två misstänkta i 6 Brott har gjort tillsammans. Blir en sidohändelse
  #  -  Tidsresa       tidsresa.rb        Egen händelse, från raderna om tid i 10 Annan händelse
  #  -  Skattjakt      skattjakt.rb       Egen händelse, från raderna om Graalen och Agharta i 10 Annan händelse
  #  -  Rättegång      rattegang.rb       Egen händelse, från raderna om åtal i 10 Annan händelse
  #  -  Berättelse     berattelse.rb      Gemensamt för alla händelser som berättas som huvuduppgift
  
  attr_reader :planets, :npcer, :raser
  attr_reader :planerade_bihandelser # Sidohändelser som huvuduppgiften pekar på, och som därför måste vara med
  attr_reader :kidnappning, :offer, :invasion, :krig, :naturkatastrof, :upptackt, :brott, :sidobrott, :falla, :olycka,
              :overnaturligt, :annan_handelse, :tidsresa, :skattjakt, :rattegang, :skurk, :rymdskurk, :rymdraket, :magi, :bioniskt, :djur,
              :sak, :musik, :soldater, :mutation, :idrott, :psi, :plats, :stralar, :vittne, :ofardighet, :vaxt
  
  def initialize(seed = nil)
    # Spara och skriv ut fröet som faktiskt används, så att samma scenario kan tas fram igen med Scenario.new(frö)
    @seed = seed || rand(1_000_000_000)
    srand(@seed)
    puts "Frö: #{@seed}"
    self.nollstall
    
    @offer          = Offer.new(self)
    @kidnappning    = Kidnappning.new(self)
    @invasion       = Invasion.new(self)
    @krig           = Krig.new(self)
    @naturkatastrof = Naturkatastrof.new(self)
    @upptackt       = Upptackt.new(self)
    @brott          = Brott.new(self)
    @sidobrott      = Sidobrott.new(self)
    @falla          = Falla.new(self)
    @olycka         = Olycka.new(self)
    @overnaturligt  = Overnaturligt.new(self)
    @annan_handelse = AnnanHandelse.new(self)
    @tidsresa       = Tidsresa.new(self)
    @skattjakt      = Skattjakt.new(self)
    @rattegang      = Rattegang.new(self)
    @skurk          = Skurk.new(self)
    @rymdskurk      = Rymdskurk.new(self)
    @rymdraket      = Rymdraket.new(self)
    @magi           = Magi.new(self)
    @bioniskt       = Bioniskt.new(self)
    @djur           = Djur.new(self)
    @sak            = Sak.new(self)
    @musik          = Musik.new(self)
    @soldater       = Soldater.new(self)
    @mutation       = Mutation.new(self)
    @idrott         = Idrott.new(self)
    @psi            = Psi.new(self)
    @plats          = Plats.new(self)
    @stralar        = Stralar.new(self)
    @vaxt           = Vaxt.new(self)
    @vittne         = Vittne.new(self)
    @ofardighet     = Ofardighet.new(self)
  end
  
  # Töm registren över planeter, personer och raser
  def nollstall
    @planets = Hash.new
    @npcer = Hash.new
    @raser = Hash.new
    @unika_raser = Array.new
    @planerade_bihandelser = Array.new
  end
  
  # Hämta ett scenarioförslag
  def go
    self.nollstall
    Utskrift.new(self).skriv_scenario
  end
  
  # Tabell 0.1 - Scenarioidé
  # Boken har 15 både på Kidnappning och Invasion. Här hör 15 till Kidnappning.
  # Tidsresa, skattjakt och rättegång finns inte i boken. De ligger efter 100, så att bokens rader får stå kvar
  def scenarioide
    rnd = rand(125)
    return :kidnappning    if rnd < 15
    return :invasion       if rnd < 30
    return :krig           if rnd < 45
    return :naturkatastrof if rnd < 55
    return :upptackt       if rnd < 60
    return :brott          if rnd < 75
    return :falla          if rnd < 80
    return :olycka         if rnd < 85
    return :overnaturligt  if rnd < 95
    return :annan_handelse if rnd < 100
    return :tidsresa       if rnd < 110
    return :skattjakt      if rnd < 118
    return :rattegang
  end
  
  # Tabell 0.2 - Bihändelse
  def bihandelse
    rnd = rand(112)
    return :kidnappning    if rnd < 10
    return :invasion       if rnd < 15
    return :krig           if rnd < 20
    return :naturkatastrof if rnd < 30
    return :upptackt       if rnd < 45
    return :brott          if rnd < 55
    return :falla          if rnd < 70
    return :olycka         if rnd < 80
    return :overnaturligt  if rnd < 90
    return :annan_handelse if rnd < 100
    return :tidsresa       if rnd < 104
    return :skattjakt      if rnd < 108
    return :rattegang
  end
  
  # Sidohändelserna i ett scenario, 0-2 olika. Fler än så blir för mycket att hålla reda på
  # De som huvuduppgiften har planerat kommer först och är alltid med
  def bihandelser
    rnd = rand(100)
    antal   = 0 if rnd < 25
    antal ||= 1 if rnd < 75
    antal ||= 2
    typer = @planerade_bihandelser.dup
    while typer.length < antal
      typ = self.bihandelse
      typer << typ unless typer.include?(typ)
    end
    return typer
  end
  
  # Namnet på en händelse, för rubriker
  def handelsenamn(handelse)
    return {:kidnappning => 'Kidnappning', :invasion => 'Invasion', :krig => 'Krig', :naturkatastrof => 'Naturkatastrof',
            :upptackt => 'Upptäckt', :brott => 'Brott', :sidobrott => 'De misstänktas brott', :falla => 'Fälla', :olycka => 'Olycka',
            :overnaturligt => 'Övernaturligt', :annan_handelse => 'Annan händelse',
            :tidsresa => 'Tidsresa', :skattjakt => 'Skattjakt', :rattegang => 'Rättegång'}[handelse]
  end
  
  # Slå fram en hel händelse som en lista med färdiga meningar
  # En huvuduppgift berättas som en historia, en sidohändelse är kortare
  def handelse(typ, huvud = false)
    return huvud ? self.send(typ).berattelse : self.send(typ).slumpa
  end
  
  # En händelse som en kort text, för de rader i andra tabeller som hänvisar till tabell 0.1 eller 0.2
  def handelse_text(handelse)
    case handelse
    when :kidnappning    then "kidnappning av #{self.offer.slumpa}"
    when :invasion       then "invasion av #{self.invasion.invasionsstyrka.chomp(',')}, och platsen är #{self.plats.slumpa}"
    when :krig           then "krig mellan två parter #{self.plats.var_utomhus}, eftersom #{self.krig.krigsorsak_text}"
    when :naturkatastrof then self.naturkatastrof.katastroftyp.chomp('.')
    when :upptackt       then self.upptackt.text
    when :brott          then "ett brott: #{self.brott.text}"
    when :falla          then "en fälla: #{self.falla.text}"
    when :olycka         then "en #{self.olycka.olycksskala}"
    when :overnaturligt  then "#{self.overnaturligt.text}, och platsen är #{self.plats.slumpa}"
    when :tidsresa       then self.tidsresa.text
    when :skattjakt      then self.skattjakt.text
    when :rattegang      then self.rattegang.text
    else                      self.annan_handelse.text
    end
  end
  
  # Prova enstaka tabeller. Det här är vad go gjorde innan tabell 0.1 och 0.2 fanns
  def prova_tabeller
    self.nollstall
    
#    10.times do
#      puts self.naturkatastrof.katastroftyp
#      puts
#    end
#    puts self.krig.ras
#    puts
#    puts '....'
#    puts
    2.times do
      puts self.plats.slumpa
      puts self.musik.slumpa
#      puts self.overnaturligt.ond_gud
#      puts self.idrott.skidsport
#      puts self.plats.slumpa
#      puts self.djur.slumpa(true)
#      puts self.djur.slumpa(false)
    end
#    puts
#    self.ny_person
#    self.ny_person
#    self.ny_person
    self.ny_person
    self.skurk.slumpa
    self.rymdskurk.slumpa
    self.ny_person(:ar_magiker => true)
#    self.ny_planet
#    self.ny_planet
#    self.ny_planet
#    self.ny_planet
#    self.ny_ras
#    self.ny_ras
#    self.ny_ras
#    self.ny_ras

    Utskrift.new(self).skriv_register
  end
  
  # Fyller i luckorna i en text, till exempel '%{djur}'. Luckorna finns i Tabell#detalj
  def fyll_luckor(text)
    return @ofardighet.fyll(text)
  end
  
# is_man, is_ond, har_relation, ar_magiker, ar_rymdskurk
  def ny_person(options=Hash.new)
    options ||= Hash.new
    options[:scenario] ||= self
    if rand(100) < 95
      person = Person.new(options)
    else
      person = Monster.overnat_varelse(options)
    end
    add_npc(person)
    return person
  end
#  def nytt_monster(options=Hash.new)
#    person = Monster.overnat_varelse(options)
#    @npcer[person.name] = person
#    return person
#  end
  def ny_planet
    planet = Planet.new(self)
    @planets[planet.name] = planet
    return planet
  end
  def ny_ras(is_befolkning=false, set_fortplantning=true)
    bem = Bem.new(self, is_befolkning, set_fortplantning)
    @raser[bem.name] = bem
    return bem
  end

  # Lägg till en NPC till scenariot
  def add_npc(person)
    @npcer[person.name] = person
  end

  # Skapar en person med en roll och returnerar namn och roll som text
  def roll(roll)
    return "#{self.ny_person(:yrke => roll).name} (#{roll})"
  end
  
  def random_person(boplats=nil, forbidden_name=nil, options=Hash.new)
    if @npcer.length > 2 && rand(100) < 90
      sample = @npcer.to_a.sample
      if forbidden_name.nil? || (sample[0] != forbidden_name)
        sample[1].boplatser << boplats if boplats.present?
        return sample[1]
      end
    end

    return self.ny_person(options.merge({:boplats => boplats}))
  end
  def random_planet(forbidden_name=nil)
    if @planets.length > 2 && rand(100) < 90
      sample = @planets.to_a.sample
      return sample[1] if forbidden_name.nil? || (sample[0] != forbidden_name)
    end
    return self.ny_planet
  end
  # Plocka fram en slumpmässigt ny eller existerande ras
  def random_ras(forbidden_name=nil, is_befolkning=true)
    if @raser.length > 1 && rand(100) < 75
      sample = @raser.to_a.sample
      if !@unika_raser.include?(sample[1]) && !(!is_befolkning && sample[1].is_befolkning?) # Om det inte är befolkning i arg och sample är befolkning ska den inte väljas
        return sample[1] if forbidden_name.nil? || (sample[0] != forbidden_name)
      end
    end
    return self.ny_ras(is_befolkning)
  end
  # Plocka fram en unik ras som inte används på andra ställen
  def ny_unik_ras
    bem = ny_ras
    while @unika_raser.include? bem 
      bem = ny_ras
    end
    @unika_raser << bem
    @raser[bem.name] = bem
  end
  
end
