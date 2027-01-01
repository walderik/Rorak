# Tabell 13 - Rymdraket, med alla material
class Rymdraket < Tabell
  MTRLS_FLOATING = ['terpentin','syra','slem','gelatin','vatten','alkohol','urin','blod','tid (ja, det är en vätska, kanske)','olja','kvicksilver','brom','fludium',
                    'jod','bensin','tjära','flytande uran','supraledare','supranäring','gift','nitroglycerin','flytande ondska','svavelsyra','kungsvatten','klor','saltvatten',
                    'galla','te','kaffe','metanol','flytande entropi','raketbränsle','rengöringsmedel','såpa','träsprit']
  
  OVANLIGA_MATERIAL = ['antimateria','papper','mörk materia','kondenserad eter','flogiston','transuran','de vises sten','antigravitationskristall','minneskristaller','manakristaller']
  
  FINA_MATERIAL = ['nysilver','stål','amalgam','krom','mässing','sterlingsilver','bärnsten']
  
  ORGANISKA_MATERIAL = ['organiska utsöndringar','muskler','tvål','läder','velour','bakelit','gjutjärn','ben']
  
  HARDA_MATERIAL = ['sten','marmor','gråsten','sandsten','glas','trä','plåt','plast','bly','platina','koppar','keramiskt material','kisel','zink','rubin','grafit','safir',
                    'tungsten','diamant','kristall','arsenik','guld','silver','brons','fosfor','pigment','uran','plutonium','pyrit','aluminium','kol',
                    'nylon','tellurium','bly','elektrum','guld','osmium','iridium','flinta']
  
  MATERIALEGENSKAPER = %w{komprimerad svampartad frätande kylande röd grön glänsande svart purpurfärgad glödande radioaktiv självlysande oljig kristallin levande spröd}
  
  MATERIAL_ETT    = /(silver|stål|krom|läder|papper|järn|glas|trä|bly|guld|uran|ium|kol|material|nylon|elektrum|amalgam|flogiston|slem|gelatin|vatten|blod|brom|jod|te|kaffe|bränsle|medel|glycerin|klor)\z/
  MATERIAL_FLERA  = /(muskler|utsöndringar|kristaller|strålar|ben)\z/
  
  VATSKEEGENSKAPER = ['kall','kokande','frätande','illaluktande','giftig','självlysande','oljig','attackerande']
  
  # Hela raketen som en fras som går att använda mitt i en mening
  def slumpa
    storlek    = self.storlek
    drivs_med  = self.framdrivning
    alder      = self.alder.sub(/\Aung\z/, 'ny')
    # Bara en form, ett utseende och ett sätt att landa. Allt som raketen 'är' skrivs ihop på slutet
    egenskaper = Array.new(rand(3)+1){ self.attribut }.uniq{|text| text[/formad|ser ut|landar/].to_s.sub('formad', 'ser ut').presence || text}
    ar, ovriga = egenskaper.partition{|text| text.start_with?('är ')}
    egenskaper = ["drivs med #{drivs_med}"] + ovriga
    egenskaper << 'är ' + Tabell.lista(ar.map{|text| text.sub('är ', '')}) if ar.present?
    # Åldrar som 'från framtiden' passar bäst efter ordet rymdraket
    return "en #{storlek} rymdraket #{alder} som #{Tabell.lista(egenskaper)}" if alder.start_with?('från')
    return "en #{alder}, #{storlek} rymdraket som #{Tabell.lista(egenskaper)}"
  end
  
  # Tabell 20.1 - Storlek
  def storlek
    rnd = rand(100)
    return 'odefinierbart stor' if rnd < 3
    return 'storleksväxlande'   if rnd < 10
    return 'mikroskopisk'       if rnd < 18
    return 'pytteliten'         if rnd < 29
    return 'liten'              if rnd < 43
    return 'medelstor'          if rnd < 59
    return 'stor'               if rnd < 72
    return 'jättelik'           if rnd < 82
    return 'gigantisk'          if rnd < 90
    return 'mer än gigantisk'   if rnd < 97
    return 'immateriell'
  end
  
  # Tabell 13.1 - Framdrivning. Texten 'Drivs med ...'
  def framdrivning(enkel = false)
    rnd = rand(enkel ? 98 : 100)
    return @scenario.stralar.slumpa                                   if rnd < 2
    return 'fält'                                                     if rnd < 5
    return 'skovelhjul'                                               if rnd < 7
    return 'ögonblicklig teleportering'                               if rnd < 10
    return 'vikningar av rymden'                                      if rnd < 13
    return 'rymdhål'                                                  if rnd < 16
    return 'explosioner'                                              if rnd < 19
    return @scenario.djur.slumpa(false)                               if rnd < 21
    return 'raketer'                                                  if rnd < 24
    return "PSI (#{@scenario.psi.slumpa})"                            if rnd < 27
    return 'ånga'                                                     if rnd < 30
    return 'gengas'                                                   if rnd < 32
    return 'elastisk töjning'                                         if rnd < 34
    return "slavar av rasen #{@scenario.random_ras(nil, false).name}" if rnd < 36
    return 'växande'                                                  if rnd < 38
    return 'rymdosmos'                                                if rnd < 40
    return 'kapillärkraft'                                            if rnd < 42
    return 'ren viljestyrka'                                          if rnd < 44
    return 'osannolikhetsdrift'                                       if rnd < 47
    return 'fjärrlim'                                                 if rnd < 49
    return 'magnetism'                                                if rnd < 52
    return 'laserkanon'                                               if rnd < 55
    return 'pendeldrift'                                              if rnd < 57
    return 'gravitation'                                              if rnd < 60
    return 'kanoner'                                                  if rnd < 62
    return 'atombomber'                                               if rnd < 65
    return 'virus'                                                    if rnd < 67
    return 'ben'                                                      if rnd < 69
    return 'vingar'                                                   if rnd < 71
    return 'rymdhopp'                                                 if rnd < 74
    return 'hyperrymd'                                                if rnd < 77
    return @scenario.musik.slumpa                                     if rnd < 79
    return 'surfande på rymdvågor'                                    if rnd < 81
    return 'solvind'                                                  if rnd < 83
    return 'ondska'                                                   if rnd < 85
    return 'en fängslad demon'                                        if rnd < 88
    return 'kidnappade offer'                                         if rnd < 90
    return 'linor'                                                    if rnd < 92
    return 'något okänt'                                              if rnd < 94
    return 'kärlek'                                                   if rnd < 96
    return 'meditation'                                               if rnd < 98
    # 1D6+1 olika sätt
    return Tabell.lista(Array.new(rand(6)+2){ self.framdrivning(true) }.uniq)
  end
  
  # Tabell 13.2 - Ålder. Används för rymdraketer och magiker
  def alder(neutrum = false)
    rnd = rand(100)
    return "från en annan tid (#{@scenario.plats.niva})" if rnd < 5
    return neutrum ? 'uråldrigt' : 'uråldrig'                          if rnd < 15
    return neutrum ? 'gammalt'   : 'gammal'                            if rnd < 33
    return neutrum ? 'normalt gammalt' : 'normalt gammal'              if rnd < 60
    return neutrum ? 'nytt'      : 'ung'                               if rnd < 82
    return 'från framtiden'                                            if rnd < 97
    return 'från ett annat universum'
  end
  
  # Tabell 13.3 - Attribut. Texten 'Raketen ...'
  def attribut
    rnd = rand(100)
    return 'är grön'                                                                if rnd < 1
    return 'är slemmig'                                                             if rnd < 2
    return "är levande (#{Bem.livsaskadning(@scenario)})"                           if rnd < 4
    return 'är äcklig'                                                              if rnd < 6
    return "är byggd av #{self.material_hard}"                                      if rnd < 9
    return 'är fascinerande'                                                        if rnd < 10
    return 'är sönder'                                                              if rnd < 12
    return 'är motivlackerad'                                                       if rnd < 14
    return 'är bullrande'                                                           if rnd < 16
    return 'är tyst'                                                                if rnd < 18
    return 'spyr ut avgaser'                                                        if rnd < 20
    return 'är graciös'                                                             if rnd < 22
    return 'har mycket antenner'                                                    if rnd < 23
    return 'har blinkande ljus'                                                     if rnd < 25
    return 'är tefatsformad'                                                        if rnd < 27
    return 'ser ut som ett tåg'                                                     if rnd < 29
    return 'är grotesk'                                                             if rnd < 30
    return 'har vingar'                                                             if rnd < 32
    return 'har ett häftigt utseende'                                               if rnd < 33
    return 'har passagerare'                                                        if rnd < 35
    return 'har segel'                                                              if rnd < 36
    return 'är öppen'                                                               if rnd < 37
    return 'är snabb'                                                               if rnd < 39
    return 'är osynlig'                                                             if rnd < 41
    return 'är genomskinlig'                                                        if rnd < 43
    return 'är vacker'                                                              if rnd < 44
    return "är fuktig av #{self.material_floating}"                                 if rnd < 45
    return 'är flytande'                                                            if rnd < 46
    return 'framkallar mutationer'                                                  if rnd < 47
    return 'är föränderlig'                                                         if rnd < 48
    return 'kan tänka'                                                              if rnd < 50
    return 'är viktlös'                                                             if rnd < 51
    return 'luktar illa'                                                            if rnd < 53
    return 'är slumpmässig'                                                         if rnd < 54
    return 'håller på att falla sönder'                                             if rnd < 55
    return "sänder ut #{@scenario.stralar.slumpa}"                                  if rnd < 57
    return 'ser ut som en stridsvagn'                                               if rnd < 58
    return 'har många vapen'                                                        if rnd < 60
    return 'är uppbyggd av moduler'                                                 if rnd < 62
    return 'är murad'                                                               if rnd < 63
    return 'kan fortplanta sig'                                                     if rnd < 64
    return 'är religiös'                                                            if rnd < 65
    return "är byggd av #{self.material_floating}"                                  if rnd < 66
    return 'är raketformad'                                                         if rnd < 68
    return 'har fartfenor'                                                          if rnd < 70
    return 'har observationsfönster'                                                if rnd < 72
    return 'är bolmande'                                                            if rnd < 73
    return 'landar vertikalt'                                                       if rnd < 75
    return 'är självlysande'                                                        if rnd < 76
    return 'är täckt av reklam'                                                     if rnd < 77
    return 'är uppblåsbar'                                                          if rnd < 78
    return 'landar horisontellt'                                                    if rnd < 79
    return "har ett laboratorium för en #{@scenario.upptackt.vetenskapsman}"        if rnd < 81
    return "fraktar #{@scenario.sak.slumpa(false)}"                                 if rnd < 83
    return "kan " + Tabell.lista(Array.new(rand(3)+1){ @scenario.psi.slumpa }.uniq) if rnd < 84
    return 'sprakar'                                                                if rnd < 85
    return 'ryker'                                                                  if rnd < 87
    # 88 Annan egenskap [Tab. 20.6] passar bara levande varelser, så slå om
    return self.attribut     if rnd < 88
    return 'är guldfärgad'   if rnd < 89
    return 'är skrämmande'   if rnd < 91
    return 'är långsam'      if rnd < 93
    return 'är hemtrevlig'   if rnd < 94
    return 'är rostig'       if rnd < 96
    return 'har arbetsarmar' if rnd < 97
    return 'har ben'
  end
  
  # Tabell 13.3.1 - Hårt material
  def material_hard
    return "kristalliserade #{@scenario.stralar.slumpa}" if rand(100) < 3
    return self.fruset if rand(100) < 3
    if rand(100) < 7
      mtrl = OVANLIGA_MATERIAL.sample
    elsif rand(100) < 5
      mtrl = FINA_MATERIAL.sample
    elsif rand(100) < 5
      mtrl = ORGANISKA_MATERIAL.sample 
    else
      mtrs = HARDA_MATERIAL
    end
    mtrl ||= mtrs.sample
    
    prefixes = MATERIALEGENSKAPER
    prefix = prefixes.sample
    return (self.boj(prefix, mtrl) + ' ' + mtrl) if rand(100) < 6
    if rand(100) < 6
      prefix2 = prefix
      while prefix2 == prefix do
        prefix2 = prefixes.sample
      end
      return self.boj(prefix, mtrl) + ' och ' + self.boj(prefix2, mtrl) + ' ' + mtrl
    end
    return mtrl
  end
  
  # En frusen vätska: 'fruset kvicksilver' eller 'frusen bensin'
  def fruset
    vatska = self.material_floating.sub(/\A(en|flytande) /, '')
    return self.boj('frusen', vatska.split(/ med | som | \(/).first) + ' ' + vatska
  end
  
  # Allt som finns av ett material: 'allt guld', 'all sandsten' eller 'alla muskler'
  def allt_material
    material = self.material_hard
    return 'allt ' + material if material =~ MATERIAL_ETT
    return (material =~ MATERIAL_FLERA ? 'alla ' : 'all ') + material
  end
  
  # Böjer en materialegenskap så att den passar materialet
  def boj(egenskap, material)
    return Tabell.neutrum(egenskap) if material =~ MATERIAL_ETT
    return Tabell.plural(egenskap)  if material =~ MATERIAL_FLERA
    return egenskap
  end
  
  # Tabell 13.3.2 - Flytande material
  def material_floating
    if rand(100)<4
      mtrl = "en vätska med samma egenskaper som #{@scenario.stralar.slumpa}"
    elsif rand(100)<4
      mtrl = "en drog som ger #{@scenario.magi.slumpa(true)}"
    else
      mtrl = MTRLS_FLOATING.sample
    end
    mtrl = self.boj(VATSKEEGENSKAPER.sample, mtrl) + ' ' + mtrl.sub(/\Aen /, '') if rand(100) < 13
    return mtrl
  end
end
