# Saker, verktyg, möbler, framdrivning och forskare
module Saker
  
  # Tabell 3.2.3 - Krigsmateriel (i plural)
  def krigsmateriel
    rnd = rand(100)
    return 'flygplan'                                                if rnd < 3
    return 'laservapen'                                              if rnd < 6
    return 'ubåtar'                                                  if rnd < 9
    return 'handeldvapen'                                            if rnd < 12
    return 'kanoner'                                                 if rnd < 15
    return 'atombomber'                                              if rnd < 18
    return 'raketer'                                                 if rnd < 21
    return 'rymdraketer'                                             if rnd < 24
    return "flygande palats av #{self.material_hard}"                if rnd < 27
    return 'amfibiefordon'                                           if rnd < 30
    return 'styltgångare'                                            if rnd < 33
    return self.ray                                                  if rnd < 36
    return 'gravbälten'                                              if rnd < 39
    return "självmordstrupper (#{self.ras})"                         if rnd < 42
    return 'lönnmördare'                                             if rnd < 45
    return 'arkaiska handvapen (knivar, flintyxor med mera)'         if rnd < 48
    return 'elektronhjärnor'                                         if rnd < 51
    return 'naturkrafter'                                            if rnd < 54
    return 'flappmobiler'                                            if rnd < 57
    return 'raketstyltor'                                            if rnd < 60
    return self.sak(false) + ' som används som vapen'                if rnd < 63
    return "magi (#{self.magityp(true)})"                            if rnd < 66
    return 'bomber'                                                  if rnd < 69
    return "tränade #{self.djur(false)}"                             if rnd < 71
    return "ständigt nya uppfinningar från en #{self.vetenskapsman}" if rnd < 74
    return 'jättelika krigsrobotar'                                  if rnd < 77
    return "PSI-strålförstärkare (#{self.psi_egenskap})"             if rnd < 80
    return 'arkaiska missilvapen (pilbågar, spjut med mera)'         if rnd < 83
    return 'fällor'                                                  if rnd < 86
    return 'propaganda och reklam'                                   if rnd < 89
    return "strålpistoler (#{self.ray})"                             if rnd < 93
    return "strålkanoner (#{self.ray})"                              if rnd < 96
    return 'kontrollerad antimateria'                                if rnd < 98
    return "slavrasen #{self.random_ras(nil, false).name} utrustad med #{self.krigsmateriel}"
  end
  
  # Tabell 5.1 - Vetenskapsman. Bara typen av forskare, använd ny_vetenskapsman för en hel person
  def vetenskapsman
    rnd = rand(100)
    return 'rymdforskare'                                                     if rnd < 2
    return 'astrovetenskapsman'                                               if rnd < 3
    return 'vapenuppfinnare'                                                  if rnd < 5
    return 'upptäckare'                                                       if rnd < 7
    return 'kartograf'                                                        if rnd < 8
    return 'geolog'                                                           if rnd < 10
    return 'kemist'                                                           if rnd < 12
    return "strålningsvetenskapsman (expert på #{self.ray})"                  if rnd < 14
    return 'biolog'                                                           if rnd < 16
    return "djurforskare (expert på #{self.djur(false)})"                     if rnd < 17
    return 'kvinnoforskare'                                                   if rnd < 18
    return "metavetenskapsman (forskar om hur man blir #{self.vetenskapsman})" if rnd < 19
    return "utforskare av #{self.land}"                                       if rnd < 20
    return "historiker (expert på #{self.historie_niva}-nivå)"                if rnd < 22
    return "vapenutvecklare (#{self.krigsmateriel})"                          if rnd < 23
    return 'värmeforskare'                                                    if rnd < 24
    return 'kriminolog'                                                       if rnd < 26
    return "krönikör över rymdskurken #{self.ny_rymdskurk.name}" if rnd < 27
    return 'raketingenjör'                                                    if rnd < 29
    return "materialvetenskapsman (expert på #{self.material_hard})"          if rnd < 30
    return "fluiditetsforskare (expert på #{self.material_floating})"         if rnd < 31
    return 'forskare kring åldrandets stora hemlighet'                        if rnd < 32
    return 'doktor i invasionsteori'                                          if rnd < 33
    return "magiforskare (#{self.magityp(true)})"                             if rnd < 35
    return 'seriös ockultist'                                                 if rnd < 37
    return 'bioniker'                                                         if rnd < 38
    return "artförädlare (#{self.djur(false)})"                               if rnd < 40
    return "prylförädlare (förädlar #{self.sak(false)})"                      if rnd < 42
    return 'verktygsingenjör'                                                 if rnd < 43
    return "kompositionsingenjör (#{self.musik})"                             if rnd < 44
    return "musikvetenskapsman (expert på #{self.musik})"                     if rnd < 46
    return 'krigsforskare'                                                    if rnd < 47
    return 'doktor i strategi'                                                if rnd < 49
    return "professor (#{self.vetenskapsman})"                                if rnd < 52
    return "BeM-forskare (expert på #{self.random_ras(nil, false).name})"     if rnd < 54
    return 'humanist'                                                         if rnd < 56
    return 'mutationsingenjör'                                                if rnd < 57
    return "planetutforskare (utforskar #{self.random_planet.name})"          if rnd < 59
    return "himlakroppsvetenskapsman (studerar #{HimlaKropp.random(self)})"   if rnd < 61
    return "idrottsvetenskapsman (expert på #{self.idrott})"                  if rnd < 62
    return 'astronom'                                                         if rnd < 64
    return 'fysiker'                                                          if rnd < 66
    return 'beteendevetare'                                                   if rnd < 68
    return 'atomforskare'                                                     if rnd < 70
    return 'matematiker'                                                      if rnd < 72
    return 'hypnotisör'                                                       if rnd < 73
    return "PSI-vetenskapsman (kan själv '#{self.psi_egenskap}')"             if rnd < 74
    return 'drömforskare'                                                     if rnd < 75
    return "robotuppfinnare (#{Person::ROBOTAR.sample}robotar)"               if rnd < 77
    return 'dimensionsutforskare'                                             if rnd < 78
    return 'antropolog'                                                       if rnd < 80
    return 'arkeolog'                                                         if rnd < 82
    return 'tortyringenjör'                                                   if rnd < 83
    return 'utforskare av övernaturliga varelser'                             if rnd < 84
    return 'teolog'                                                           if rnd < 86
    return "konsthistoriker (expert på #{self.historie_niva}-nivå)"           if rnd < 88
    return "sökare efter #{self.mystiskt_land}"                               if rnd < 90
    return "PSI-utforskare (undersöker '#{self.psi_egenskap}')"               if rnd < 92
    return 'medicinare'                                                       if rnd < 94
    return "utforskare av #{self.mytisk_plats}"                               if rnd < 96
    return 'undervattensingenjör'                                             if rnd < 98
    return 'filosof'
  end
  
  # Skapar en person som är vetenskapsman
  def ny_vetenskapsman(options=Hash.new)
    return self.ny_person((options || Hash.new).merge({:yrke => self.vetenskapsman}))
  end
  
  # Tabell 13.1 - Framdrivning. Texten 'Drivs med ...'
  def framdrivning(enkel = false)
    rnd = rand(enkel ? 98 : 100)
    return self.ray                                              if rnd < 2
    return 'fält'                                                if rnd < 5
    return 'skovelhjul'                                          if rnd < 7
    return 'ögonblicklig teleportering'                          if rnd < 10
    return 'vikningar av rymden'                                 if rnd < 13
    return 'rymdhål'                                             if rnd < 16
    return 'explosioner'                                         if rnd < 19
    return self.djur(false)                                      if rnd < 21
    return 'raketer'                                             if rnd < 24
    return "PSI (#{self.psi_egenskap})"                          if rnd < 27
    return 'ånga'                                                if rnd < 30
    return 'gengas'                                              if rnd < 32
    return 'elastisk töjning'                                    if rnd < 34
    return "slavar av rasen #{self.random_ras(nil, false).name}" if rnd < 36
    return 'växande'                                             if rnd < 38
    return 'rymdosmos'                                           if rnd < 40
    return 'kapillärkraft'                                       if rnd < 42
    return 'ren viljestyrka'                                     if rnd < 44
    return 'osannolikhetsdrift'                                  if rnd < 47
    return 'fjärrlim'                                            if rnd < 49
    return 'magnetism'                                           if rnd < 52
    return 'laserkanon'                                          if rnd < 55
    return 'pendeldrift'                                         if rnd < 57
    return 'gravitation'                                         if rnd < 60
    return 'kanoner'                                             if rnd < 62
    return 'atombomber'                                          if rnd < 65
    return 'virus'                                               if rnd < 67
    return 'ben'                                                 if rnd < 69
    return 'vingar'                                              if rnd < 71
    return 'rymdhopp'                                            if rnd < 74
    return 'hyperrymd'                                           if rnd < 77
    return self.musik                                            if rnd < 79
    return 'surfande på rymdvågor'                               if rnd < 81
    return 'solvind'                                             if rnd < 83
    return 'ondska'                                              if rnd < 85
    return 'en fängslad demon'                                   if rnd < 88
    return 'kidnappade offer'                                    if rnd < 90
    return 'linor'                                               if rnd < 92
    return 'något okänt'                                         if rnd < 94
    return 'kärlek'                                              if rnd < 96
    return 'meditation'                                          if rnd < 98
    # 1D6+1 olika sätt
    return Array.new(rand(6)+2){ self.framdrivning(true) }.uniq.join(' och ')
  end
  
  # Tabell 13.3 - Attribut. Texten 'Raketen ...'
  def rymdraket_attribut
    rnd = rand(100)
    return 'är grön'                                           if rnd < 1
    return 'är slemmig'                                        if rnd < 2
    return "är levande (#{self.livsaskadning})"                if rnd < 4
    return 'är äcklig'                                         if rnd < 6
    return "är byggd av #{self.material_hard}"                 if rnd < 9
    return 'är fascinerande'                                   if rnd < 10
    return 'är sönder'                                         if rnd < 12
    return 'är motivlackerad'                                  if rnd < 14
    return 'är bullrande'                                      if rnd < 16
    return 'är tyst'                                           if rnd < 18
    return 'spyr ut avgaser'                                   if rnd < 20
    return 'är graciös'                                        if rnd < 22
    return 'har mycket antenner'                               if rnd < 23
    return 'har blinkande ljus'                                if rnd < 25
    return 'är tefatsformad'                                   if rnd < 27
    return 'ser ut som ett tåg'                                if rnd < 29
    return 'är grotesk'                                        if rnd < 30
    return 'har vingar'                                        if rnd < 32
    return 'har ett häftigt utseende'                          if rnd < 33
    return 'har passagerare'                                   if rnd < 35
    return 'har segel'                                         if rnd < 36
    return 'är öppen'                                          if rnd < 37
    return 'är snabb'                                          if rnd < 39
    return 'är osynlig'                                        if rnd < 41
    return 'är genomskinlig'                                   if rnd < 43
    return 'är vacker'                                         if rnd < 44
    return "är fuktig av #{self.material_floating}"            if rnd < 45
    return 'är flytande'                                       if rnd < 46
    return 'framkallar mutationer'                             if rnd < 47
    return 'är föränderlig'                                    if rnd < 48
    return 'kan tänka'                                         if rnd < 50
    return 'är viktlös'                                        if rnd < 51
    return 'luktar illa'                                       if rnd < 53
    return 'är slumpmässig'                                    if rnd < 54
    return 'håller på att falla sönder'                        if rnd < 55
    return "utstrålar #{self.ray}"                             if rnd < 57
    return 'ser ut som en stridsvagn'                          if rnd < 58
    return 'har många vapen'                                   if rnd < 60
    return 'är uppbyggd av moduler'                            if rnd < 62
    return 'är murad'                                          if rnd < 63
    return 'kan fortplanta sig'                                if rnd < 64
    return 'är religiös'                                       if rnd < 65
    return "är byggd av #{self.material_floating}"             if rnd < 66
    return 'är raketformad'                                    if rnd < 68
    return 'har fartfenor'                                     if rnd < 70
    return 'har observationsfönster'                           if rnd < 72
    return 'är bolmande'                                       if rnd < 73
    return 'landar vertikalt'                                  if rnd < 75
    return 'är självlysande'                                   if rnd < 76
    return 'är täckt av reklam'                                if rnd < 77
    return 'är uppblåsbar'                                     if rnd < 78
    return 'landar horisontellt'                               if rnd < 79
    return "har ett laboratorium för en #{self.vetenskapsman}" if rnd < 81
    return "fraktar #{self.sak(false)}"                        if rnd < 83
    return "kan " + Array.new(rand(3)+1){ self.psi_egenskap }.uniq.join(' och ')                                                 if rnd < 84
    return 'sprakar'                                           if rnd < 85
    return 'ryker'                                             if rnd < 87
    # 88 Annan egenskap [Tab. 20.6] passar bara levande varelser, så slå om
    return self.rymdraket_attribut                             if rnd < 88
    return 'är guldfärgad'                                     if rnd < 89
    return 'är skrämmande'                                     if rnd < 91
    return 'är långsam'                                        if rnd < 93
    return 'är hemtrevlig'                                     if rnd < 94
    return 'är rostig'                                         if rnd < 96
    return 'har arbetsarmar'                                   if rnd < 97
    return 'har ben'
  end
  
  # Tabell 15 - Bioniska saker. Utökad jämfört med boken, raderna från teleskopögat och nedåt är nya
  def bionisk_sak
    rnd = rand(100)
    return 'en bionisk energiprocessor'                                                         if rnd < 2
    return 'en bionisk rymdraket'                                                               if rnd < 5
    return "en bionisk #{self.random_ras(nil, false).name}"                                     if rnd < 10
    return 'en bionisk hjärna'                                                                  if rnd < 16
    return 'ett bioniskt ben'                                                                   if rnd < 20
    return 'en bionisk arm'                                                                     if rnd < 24
    return 'en talmaskin'                                                                       if rnd < 28
    return "en hand omvandlad till verktyg (#{self.verktyg(false)})"                            if rnd < 32
    return "en hand som skjuter #{self.ray}"                                                    if rnd < 37
    return "ett bioniskt djur (#{self.djur(true)})"                                             if rnd < 46
    return 'ett metallskelett'                                                                  if rnd < 50
    return "en bionisk kroppsdel (#{self.kroppsdel})"                                           if rnd < 56
    return "en miniatyriserad kroppsdel (#{self.kroppsdel})"                                    if rnd < 61
    return "en annan bionisk sak (#{self.sak(false)})"                                          if rnd < 64
    return "en inympad skurk (#{self.ny_skurk.name})"                                           if rnd < 66
    return 'ett teleskopöga som kan zooma in kanalerna på Mars'                                 if rnd < 68
    return 'ett röntgenöga (fungerar inte genom bly)'                                           if rnd < 70
    return 'ett radioöra som ibland råkar ta in dansmusik'                                      if rnd < 71
    return "ett radioöra som ibland råkar ta in #{self.musik}"                                  if rnd < 73
    return "en näsa som kan lukta sig till #{self.ray}"                                         if rnd < 75
    return 'en inbyggd räknesticka i underarmen'                                                if rnd < 77
    return 'en inopererad radiomottagare till en jättelik elektronhjärna'                       if rnd < 80
    return 'ett atomdrivet hjärta som tickar hörbart'                                           if rnd < 82
    return 'gälar för träsken och haven på Venus'                                               if rnd < 84
    return 'raketfötter'                                                                        if rnd < 86
    return 'magnetiska fotsulor'                                                                if rnd < 88
    return "hud av #{self.material_hard}"                                                       if rnd < 90
    return "blod utbytt mot #{self.material_floating}"                                          if rnd < 92
    return "en extra kroppsdel (#{self.kroppsdel}) från en #{self.random_ras(nil, false).name}" if rnd < 95
    return 'en självförstöringsmekanism som någon annan har knappen till'                       if rnd < 97
    return "ett bioniskt hjälpmedel för #{self.idrott(false)}"
  end
  
  # Tabell 17 - Sak
  # med_niva talar om ifall saken också ska få en civilisationsnivå från tabell 27.2
  def sak(med_niva = true)
    return "#{self.sak(false)} (#{self.historie_niva}-nivå)" if med_niva
    rnd = rand(100)
    return "en bok med #{self.sanning? ? 'sann' : 'falsk'} vishet eller profetia" if rnd < 1
    return "en äventyrsbok som är #{self.sanning? ? 'sann' : 'påhittad'}"     if rnd < 2
    return 'en bok'                                                           if rnd < 3
    return self.mobel(false)                                                  if rnd < 9
    return 'ett golv eller en vägg'                                           if rnd < 10
    return 'kontorsutrustning'                                                if rnd < 11
    return 'en maträtt'                                                       if rnd < 12
    return self.verktyg(false)                                                if rnd < 18
    return 'en bomb'                                                          if rnd < 19
    return 'ett prydnadsföremål'                                              if rnd < 20
    return 'en skatt'                                                         if rnd < 21
    return 'kommunikationsutrustning'                                         if rnd < 22
    return Rymdraket.new(self).to_s                                           if rnd < 25
    return 'en räknesticka'                                                   if rnd < 26
    return self.krigsmateriel                                                 if rnd < 29
    return "utrustning för #{self.idrott}"                                    if rnd < 30
    return "ett robotdjur (#{self.djur(true)})"                               if rnd < 31
    return self.bionisk_sak                                                   if rnd < 34
    return "magisk utrustning för #{self.magityp(true)}"                      if rnd < 37
    return "forskningsutrustning för en #{self.vetenskapsman}"                if rnd < 38
    return "en souvenir av #{self.material_hard}"                             if rnd < 39
    return 'ett kraftfält'                                                    if rnd < 40
    return 'en generator'                                                     if rnd < 41
    return 'en vulkan'                                                        if rnd < 42
    return "en strålkälla (#{self.ray})"                                      if rnd < 43
    return 'en spritflaska'                                                   if rnd < 44
    return 'kläder'                                                           if rnd < 45
    return 'en växt'                                                          if rnd < 46
    return "en #{Person::ROBOTAR.sample}robot"                                if rnd < 47
    return 'en leksak'                                                        if rnd < 48
    return 'ett transportmedel'                                               if rnd < 49
    return 'ett ordensband'                                                   if rnd < 50
    return 'pengar'                                                           if rnd < 51
    return "en oidentifierbar grej av #{self.material_hard}"                  if rnd < 52
    return "en behållare med #{self.material_floating}"                       if rnd < 53
    return "en religiös symbol för #{self.livsaskadning(true, false)} tro"                                                             if rnd < 54
    return 'en konservburk'                                                   if rnd < 55
    return 'en tidningsartikel'                                               if rnd < 56
    return "en #{self.sanning? ? 'äkta' : 'falsk'} karta"                     if rnd < 57
    return 'ett telegram'                                                     if rnd < 58
    return 'en katastrofgenerator'                                            if rnd < 59
    return "en miniatyriserad himlakropp (#{HimlaKropp.random(self)})"        if rnd < 60
    return 'korrosionsvätska'                                                 if rnd < 61
    return 'en rustning'                                                      if rnd < 62
    return 'en efterlysning'                                                  if rnd < 63
    return "en strålpistol (#{self.ray})"                                     if rnd < 64
    return 'ett fredsfördrag'                                                 if rnd < 65
    return 'supergödning'                                                     if rnd < 66
    return 'avlyssningsutrustning'                                            if rnd < 67
    return self.mobel(false) + ' av diamant'                                  if rnd < 69
    return 'en apparat som frammanar övernaturliga varelser'                  if rnd < 70
    return 'en del av en elektronhjärna'                                      if rnd < 71
    return 'en förstoringsapparat'                                            if rnd < 72
    return 'en gravplats'                                                     if rnd < 73
    return "ett monument över en #{self.ledare}"                                      if rnd < 74
    return 'krigsplaner'                                                      if rnd < 75
    return 'en översättningsmaskin'                                           if rnd < 76
    return 'en liten båt'                                                     if rnd < 77
    return 'fiskeutrustning'                                                  if rnd < 78
    return 'en tavla'                                                         if rnd < 79
    return 'en skulptur'                                                      if rnd < 80
    return 'dykarutrustning'                                                  if rnd < 81
    return 'en dimensionsport'                                                if rnd < 82
    return 'en reklamtavla'                                                   if rnd < 83
    return 'en tupé'                                                          if rnd < 84
    return 'en kamera'                                                        if rnd < 85
    return 'en bakelitradio'                                                  if rnd < 86
    return "en grimoire (#{self.magityp(true)})"                              if rnd < 87
    return 'uran'                                                             if rnd < 88
    return 'ammunition'                                                       if rnd < 89
    return "en antikvitet (#{self.mobel(false)})"                             if rnd < 90
    return "en antikvitet (#{self.verktyg(false)})"                           if rnd < 91
    return 'aktier i ett interplanetärt bolag'                                if rnd < 92
    return "id-handlingar som tillhör skurken #{self.ny_skurk.name}"                                           if rnd < 93
    return "en vägbeskrivning till rymdskurken #{self.ny_rymdskurk.name}" if rnd < 94
    return 'alkohol'                                                          if rnd < 95
    return 'en krycka'                                                        if rnd < 96
    return "en hjärna i en glaslåda (tillhörde en #{self.vetenskapsman})"     if rnd < 97
    return "en hjärna i en glasburk (tillhörde en #{self.ledare})"                                  if rnd < 98
    # PSI-egenskaper, 2D6 st
    return "en superhjärna i en blykapsel som kan " + Array.new(rand(6)+rand(6)+2){ self.psi_egenskap }.uniq.join(' och ')                                                        if rnd < 99
    return 'en lampa med en ande'
  end
  
  # Tabell 17.1 - Möbel
  def mobel(med_stil = true)
    return "#{self.mobel(false)} (#{self.historie_niva}-stil)" if med_stil
    rnd = rand(100)
    return 'en stol'                                if rnd < 5
    return 'en tron'                                if rnd < 10
    return 'en soffa'                               if rnd < 15
    return 'en säng'                                if rnd < 20
    return "en djurkorg för #{self.djur(false)}"    if rnd < 25
    return 'ett bord'                               if rnd < 30
    return 'ett kontrollbord'                       if rnd < 35
    return 'ett skrivbord'                          if rnd < 40
    return 'en bänk'                                if rnd < 45
    return 'en verktygsbänk'                        if rnd < 50
    return 'en radioapparat'                        if rnd < 55
    return 'en bokhylla'                            if rnd < 60
    return 'ett skåp'                               if rnd < 65
    return "ett omklädningsskåp för #{self.idrott}" if rnd < 70
    return 'en spegel'                              if rnd < 75
    return 'ett badkar'                             if rnd < 80
    return 'ett notställ'                           if rnd < 85
    return 'en kista'                               if rnd < 90
    return 'en matta'                               if rnd < 95
    return 'ett verktygsskåp'
  end
  
  # Tabell 17.2 - Verktyg
  def verktyg(med_niva = true)
    return "#{self.verktyg(false)} (#{self.historie_niva}-nivå)" if med_niva
    rnd = rand(91) # 92-00 bestämmer Galactic Overlord själv
    return 'en hyvel'                                  if rnd < 2
    return 'en kniv'                                   if rnd < 4
    return 'en tumstock'                               if rnd < 6
    return 'en borrmaskin'                             if rnd < 8
    return 'ett släpvinkeldrag'                        if rnd < 10
    return 'en fräs'                                   if rnd < 12
    return 'en svarv'                                  if rnd < 14
    return 'en svets'                                  if rnd < 16
    return 'en lödkolv'                                if rnd < 18
    return 'en räknesticka'                            if rnd < 20
    return 'en såg'                                    if rnd < 22
    return 'en ljusbåge'                               if rnd < 24
    return 'en röntgengenerator'                       if rnd < 26
    return "en strålbasun (#{self.ray})"               if rnd < 28
    return 'en laserkniv'                              if rnd < 30
    return 'ett ekolod'                                if rnd < 32
    return 'en radar'                                  if rnd < 34
    return 'en fjäderspännare'                         if rnd < 36
    return 'en värmeugn'                               if rnd < 38
    return 'en blåsbälg'                               if rnd < 40
    return 'en vinkelslip'                             if rnd < 43
    return 'en motorsåg'                               if rnd < 46
    return 'en sågklinga'                              if rnd < 49
    return 'en ishacka'                                if rnd < 52
    return "en PSI-förstärkare (#{self.psi_egenskap})" if rnd < 55
    return 'en raketrengörare'                         if rnd < 57
    return 'en skrivmaskin'                            if rnd < 59
    return 'en hammare'                                if rnd < 61
    return 'en kofot'                                  if rnd < 63
    return 'en vakuumpump'                             if rnd < 65
    return "en strålkristall (#{self.ray})"            if rnd < 67
    return 'laboratorieutrustning'                     if rnd < 70
    return 'ett mikroskop'                             if rnd < 72
    return 'en kikare'                                 if rnd < 74
    return 'ett teleskop'                              if rnd < 76
    return 'ett tortyrredskap'                         if rnd < 78
    return 'tidsreseutrustning'                        if rnd < 80
    return 'måleriutrustning'                          if rnd < 82
    return "en strålinställare (#{self.ray})"          if rnd < 84
    return 'en stencilapparat'                         if rnd < 86
    return 'en press'                                  if rnd < 88
    return 'ett städ'                                  if rnd < 89
    return 'en hammare'                                 if rnd < 90
    return 'en kofot'
  end
  
end
