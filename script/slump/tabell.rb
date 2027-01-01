# Alla huvudtabeller ärver från den här klassen.
# slumpa slår på hela tabellen. För händelserna i tabell 2 till 10 blir det en lista med färdiga meningar,
# och text ger bara själva händelsen, så att den går att använda mitt i en mening.
# Undertabellerna är metoder i sin huvudtabells klass.
#
# Prova en tabell:      puts Scenario.new.krig
# Prova en undertabell: puts Scenario.new.plats.land
class Tabell
  def initialize(scenario)
    @scenario = scenario
  end
  
  # Fyller i luckorna i en lista med texter, till exempel %{vatska}. Används när en konstant innehåller något som slumpas
  # Tabell.fyll(MAGITYPER, :vatska => 'vatten')
  def Tabell.fyll(texter, varden)
    return texter.map{|text| text % varden}
  end
  
  # Ord som heter 'ett', resten heter 'en'. Det är slutet på ordet som räknas
  ETT_ORD = /(barn|djur|medium|öga|spöke|troll|skelett|monster|rev|slem|kryp|träd|verktyg|protektorat|skogsrå|(\A|[ -])bi)\z/i
  
  OREGELBUNDNA_ADJEKTIV = {'liten' => 'litet', 'vit' => 'vitt', 'blå' => 'blått', 'god' => 'gott', 'röd' => 'rött', 'spröd' => 'sprött',
                           'gammal' => 'gammalt', 'frusen' => 'fruset', 'försvunnen och dödförklarad' => 'försvunnet och dödförklarat'}
  
  # Ska det vara 'ett' framför texten? Tittar på huvudordet, till exempel barn i 'litet barn som gråter'
  def Tabell.ett?(text)
    huvudord = text.split(/ \(|, | (?:som|från|med|av|till|åt|på|i|vid) /).first
    return huvudord =~ ETT_ORD ? true : false
  end
  
  # Sätter 'en' eller 'ett' framför en text. Namn och texter som redan har en artikel lämnas som de är
  def Tabell.en(text)
    return text if text =~ /\A(en |ett |[[:upper:]])/ && text !~ /\APSI-/
    return (Tabell.ett?(text) ? 'ett ' : 'en ') + text
  end
  
  # Böjer ett adjektiv efter texten som kommer efter: Tabell.med_adjektiv('rik', 'litet barn') blir 'rikt litet barn'
  def Tabell.med_adjektiv(adjektiv, text)
    text = text.sub(/\A(en|ett) /, '')
    return (Tabell.ett?(text) ? Tabell.neutrum(adjektiv) : adjektiv) + ' ' + text
  end
  
  # Adjektivet som det ser ut efter 'ett'
  def Tabell.neutrum(adjektiv)
    return OREGELBUNDNA_ADJEKTIV[adjektiv] if OREGELBUNDNA_ADJEKTIV[adjektiv]
    return adjektiv                        if adjektiv =~ /(nde|t|ra)\z/
    return adjektiv.sub(/d\z/, 't')        if adjektiv =~ /(ad|nd|rd|md)\z/
    return adjektiv + 't'
  end
  
  # Adjektivet som det ser ut i plural
  def Tabell.plural(adjektiv)
    return adjektiv       if adjektiv =~ /(nde|ra)\z/
    return adjektiv + 'e' if adjektiv =~ /ad\z/
    return adjektiv + 'a'
  end
  
  # Namnet i genitiv. Namn som slutar på s, x eller z får inget extra s
  def Tabell.genitiv(namn)
    return namn =~ /[sxz]\z/i ? namn : namn + 's'
  end
  
  # Byter bara första bokstaven, till skillnad från capitalize som gör resten av texten till små bokstäver
  def Tabell.stor(text)
    return text.sub(/\A./){|c| c.upcase}
  end
  
  # Räknar upp några texter: 'a', 'a och b' eller 'a, b och c'
  def Tabell.lista(texter)
    return texter.join(' och ') if texter.length < 3
    return texter[0..-2].join(', ') + ' och ' + texter.last
  end
  
  SMA_TAL = %w(noll ett två tre fyra fem sex sju åtta nio tio elva tolv)
  
  # Siffran hör till det som står före, till exempel 'år 7' eller 'sidan 5'
  TAL_EFTER = %w(år sidan talet siffran nummer)
  
  # Snyggar till en färdig text, så att det som har satts ihop av flera tabeller blir bra svenska
  def Tabell.putsa(text)
    return Tabell.utan_dubbla_parenteser(Tabell.sma_tal(text))
  end
  
  # Små tal skrivs med bokstäver: '2 sidor' blir 'två sidor'. Siffran i ett planetnamn som 'Alfa 4' får vara kvar
  def Tabell.sma_tal(text)
    text = text.gsub(/(\A|[^[:alnum:]])((?:[[:alnum:]-]+ )?)([2-9]|1[0-2]) (?=[[:lower:]]{2})(?!st\b)/) do |hittat|
      fore, ord, tal = $1, $2, $3.to_i
      namn = ord =~ /\A[[:upper:]]/ && ord !~ /\A(Har|Varje|Om|På|I|De) /
      namn || ord =~ /\d/ || TAL_EFTER.include?(ord.strip) ? hittat : "#{fore}#{ord}#{fore == '"' && ord.empty? ? SMA_TAL[tal].capitalize : SMA_TAL[tal]} "
    end
    return text.gsub(/\b(\d*[12]):e\b/){|ordning| ordning =~ /1[12]:/ ? ordning : ordning.sub(':e', ':a') } # '2:a gången' men '12:e gången'
  end
  
  # Parenteser inne i parenteser är svåra att läsa: '(idrottare (brottning))' blir '(idrottare, brottning)'
  def Tabell.utan_dubbla_parenteser(text)
    djup = 0
    return text.gsub(/ \(|\(|\)[[:alnum:] ]?/) do |tecken|
      if tecken.end_with?('(')
        djup += 1
        djup > 1 ? (tecken.start_with?(' ') ? ', ' : '') : tecken
      else
        efter = tecken[1..-1]
        djup -= 1 if djup > 0
        djup > 0 ? (efter == ' ' ? ', ' : efter) : tecken
      end
    end
  end
  
  # Gör en text till en mening med stor bokstav och punkt
  def mening(text)
    # Texter som börjar med stor bokstav i sina egna tabeller får liten bokstav mitt i meningen
    text = text.gsub(/ (är|i|vid|mot|på|av|från|och|rasen|hos) (En|Ett|Människor|Robotar|Maskiner|Magiker|Övernaturliga|Rymdmonsterrasen|Rymdskurken|Rymdskurkarna|Förklädda) /){|ord| ord.downcase}
    text = text.strip.sub(/\A./){|c| c.upcase}
    text = text + '.' unless text =~ /[.!?]\z/
    # Ett helt citat efter ett kolon har sin punkt innanför citattecknen
    text = text.gsub(/(: "[^"]*[^".!?])"\.(?= |\z)/, '\1."').gsub(/(: "[^"]*[.!?]")\./, '\1')
    return Tabell.putsa(text).sub(/\A./){|c| c.upcase}
  end
  
  # Fyller i luckorna i en enda text genom att slå på rätt tabeller, till exempel 'Lyfta %{djur}'.
  # Slår bara på de tabeller som texten behöver
  def fyll(text)
    return text.gsub(/%\{(\w+)\}/){ self.detalj($1.to_sym) }
  end
  
  # Slå på den tabell som hör till luckan
  def detalj(lucka)
    case lucka
    when :daggdjur     then return @scenario.djur.mamalian(false)
    when :djur         then return Tabell.en(@scenario.djur.slumpa)
    when :flera_djur   then return @scenario.djur.slumpa(false)
    when :fiskar       then return @scenario.djur.fisk(false)
    when :gud          then return @scenario.overnaturligt.gudanamn
    when :i_land       then return @scenario.plats.i(@scenario.plats.land)
    when :i_mytisk_plats then return @scenario.plats.i(@scenario.plats.mytisk_plats)
    when :idrott       then return @scenario.idrott.slumpa(false)
    when :insekter     then return @scenario.djur.insekt(false)
    when :kansla       then return @scenario.annan_handelse.kanslor
    when :kroppsdel    then return @scenario.mutation.kroppsdel
    when :land         then return @scenario.plats.land
    when :magi         then return @scenario.magi.slumpa(true)
    when :material     then return @scenario.rymdraket.material_hard
    when :allt_material then return @scenario.rymdraket.allt_material
    when :mobel        then return @scenario.sak.mobel(false)
    when :monster      then return Tabell.en(@scenario.overnaturligt.monstertyp.sub(/ \(.*/m, ''))
    when :musik        then return @scenario.musik.slumpa
    when :mytisk_plats then return @scenario.plats.mytisk_plats
    when :nagon        then return Tabell.en(@scenario.upptackt.persontyp)
    when :psi          then return "'#{@scenario.psi.slumpa}'"
    when :robot        then return Person::ROBOTAR.sample
    when :sak          then return @scenario.sak.verktyg(false)
    when :soldater     then return @scenario.soldater.slumpa
    when :stralar      then return @scenario.stralar.slumpa
    when :tid          then return @scenario.annan_handelse.tidshopp
    when :urtidsdjur   then return @scenario.djur.urtidsdjur(false)
    when :vatska       then return @scenario.rymdraket.material_floating
    when :vaxter       then return @scenario.vaxt.slumpa(false)
    end
  end
  
  def to_s
    return [self.slumpa].flatten.join("\n")
  end
end
