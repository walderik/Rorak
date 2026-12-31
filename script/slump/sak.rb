# Tabell 17 - Sak
class Sak < Tabell
  # Tabell 17 - Sak
  # med_niva talar om ifall saken också ska få en civilisationsnivå från tabell 27.2
  def slumpa(med_niva = true)
    return "#{self.slumpa(false)} (#{@scenario.plats.historie_niva}-nivå)" if med_niva
    rnd = rand(100)
    return "en bok med #{@scenario.annan_handelse.sanning? ? 'sann' : 'falsk'} vishet eller profetia" if rnd < 1
    return "en äventyrsbok som är #{@scenario.annan_handelse.sanning? ? 'sann' : 'påhittad'}" if rnd < 2
    return 'en bok'                                                                           if rnd < 3
    return self.mobel(false)                                                                  if rnd < 9
    return 'ett golv eller en vägg'                                                           if rnd < 10
    return 'kontorsutrustning'                                                                if rnd < 11
    return 'en maträtt'                                                                       if rnd < 12
    return self.verktyg(false)                                                                if rnd < 18
    return 'en bomb'                                                                          if rnd < 19
    return 'ett prydnadsföremål'                                                              if rnd < 20
    return 'en skatt'                                                                         if rnd < 21
    return 'kommunikationsutrustning'                                                         if rnd < 22
    return @scenario.rymdraket.slumpa                                                         if rnd < 25
    return 'en räknesticka'                                                                   if rnd < 26
    return @scenario.krig.krigsmateriel                                                       if rnd < 29
    return "utrustning för #{@scenario.idrott.slumpa}"                                        if rnd < 30
    return "ett robotdjur (#{@scenario.djur.slumpa(true)})"                                   if rnd < 31
    return @scenario.bioniskt.slumpa                                                          if rnd < 34
    return "magisk utrustning för #{@scenario.magi.slumpa(true)}"                             if rnd < 37
    return "forskningsutrustning för en #{@scenario.upptackt.vetenskapsman}"                  if rnd < 38
    return "en souvenir av #{@scenario.rymdraket.material_hard}"                              if rnd < 39
    return 'ett kraftfält'                                                                    if rnd < 40
    return 'en generator'                                                                     if rnd < 41
    return 'en vulkan'                                                                        if rnd < 42
    return "en strålkälla (#{@scenario.stralar.slumpa})"                                      if rnd < 43
    return 'en spritflaska'                                                                   if rnd < 44
    return 'kläder'                                                                           if rnd < 45
    return 'en växt'                                                                          if rnd < 46
    return "en #{Person::ROBOTAR.sample}robot"                                                if rnd < 47
    return 'en leksak'                                                                        if rnd < 48
    return 'ett transportmedel'                                                               if rnd < 49
    return 'ett ordensband'                                                                   if rnd < 50
    return 'pengar'                                                                           if rnd < 51
    return "en oidentifierbar grej av #{@scenario.rymdraket.material_hard}"                   if rnd < 52
    return "en behållare med #{@scenario.rymdraket.material_floating}"                        if rnd < 53
    return "en religiös symbol för #{Bem.livsaskadning(@scenario, true, false)} tro"          if rnd < 54
    return 'en konservburk'                                                                   if rnd < 55
    return 'en tidningsartikel'                                                               if rnd < 56
    return "en #{@scenario.annan_handelse.sanning? ? 'äkta' : 'falsk'} karta"                 if rnd < 57
    return 'ett telegram'                                                                     if rnd < 58
    return 'en katastrofgenerator'                                                            if rnd < 59
    return "en miniatyriserad himlakropp (#{HimlaKropp.random(@scenario)})"                   if rnd < 60
    return 'korrosionsvätska'                                                                 if rnd < 61
    return 'en rustning'                                                                      if rnd < 62
    return 'en efterlysning'                                                                  if rnd < 63
    return "en strålpistol (#{@scenario.stralar.slumpa})"                                     if rnd < 64
    return 'ett fredsfördrag'                                                                 if rnd < 65
    return 'supergödning'                                                                     if rnd < 66
    return 'avlyssningsutrustning'                                                            if rnd < 67
    return self.mobel(false) + ' av diamant'                                                  if rnd < 69
    return 'en apparat som frammanar övernaturliga varelser'                                  if rnd < 70
    return 'en del av en elektronhjärna'                                                      if rnd < 71
    return 'en förstoringsapparat'                                                            if rnd < 72
    return 'en gravplats'                                                                     if rnd < 73
    return "ett monument över en #{@scenario.offer.ledare}"                                   if rnd < 74
    return 'krigsplaner'                                                                      if rnd < 75
    return 'en översättningsmaskin'                                                           if rnd < 76
    return 'en liten båt'                                                                     if rnd < 77
    return 'fiskeutrustning'                                                                  if rnd < 78
    return 'en tavla'                                                                         if rnd < 79
    return 'en skulptur'                                                                      if rnd < 80
    return 'dykarutrustning'                                                                  if rnd < 81
    return 'en dimensionsport'                                                                if rnd < 82
    return 'en reklamtavla'                                                                   if rnd < 83
    return 'en tupé'                                                                          if rnd < 84
    return 'en kamera'                                                                        if rnd < 85
    return 'en bakelitradio'                                                                  if rnd < 86
    return "en grimoire (#{@scenario.magi.slumpa(true)})"                                     if rnd < 87
    return 'uran'                                                                             if rnd < 88
    return 'ammunition'                                                                       if rnd < 89
    return "en antikvitet (#{self.mobel(false)})"                                             if rnd < 90
    return "en antikvitet (#{self.verktyg(false)})"                                           if rnd < 91
    return 'aktier i ett interplanetärt bolag'                                                if rnd < 92
    return "id-handlingar som tillhör skurken #{@scenario.skurk.slumpa.name}"                 if rnd < 93
    return "en vägbeskrivning till rymdskurken #{@scenario.rymdskurk.slumpa.name}"            if rnd < 94
    return 'alkohol'                                                                          if rnd < 95
    return 'en krycka'                                                                        if rnd < 96
    return "en hjärna i en glaslåda (tillhörde en #{@scenario.upptackt.vetenskapsman})"       if rnd < 97
    return "en hjärna i en glasburk (tillhörde en #{@scenario.offer.ledare})"                 if rnd < 98
    # PSI-egenskaper, 2D6 st
    return "en superhjärna i en blykapsel som kan " + Array.new(rand(6)+rand(6)+2){ @scenario.psi.slumpa }.uniq.join(' och ') if rnd < 99
    return 'en lampa med en ande'
  end
  
  # Tabell 17.1 - Möbel
  def mobel(med_stil = true)
    return "#{self.mobel(false)} (#{@scenario.plats.historie_niva}-stil)" if med_stil
    rnd = rand(100)
    return 'en stol'                                            if rnd < 5
    return 'en tron'                                            if rnd < 10
    return 'en soffa'                                           if rnd < 15
    return 'en säng'                                            if rnd < 20
    return "en djurkorg för #{@scenario.djur.slumpa(false)}"    if rnd < 25
    return 'ett bord'                                           if rnd < 30
    return 'ett kontrollbord'                                   if rnd < 35
    return 'ett skrivbord'                                      if rnd < 40
    return 'en bänk'                                            if rnd < 45
    return 'en verktygsbänk'                                    if rnd < 50
    return 'en radioapparat'                                    if rnd < 55
    return 'en bokhylla'                                        if rnd < 60
    return 'ett skåp'                                           if rnd < 65
    return "ett omklädningsskåp för #{@scenario.idrott.slumpa}" if rnd < 70
    return 'en spegel'                                          if rnd < 75
    return 'ett badkar'                                         if rnd < 80
    return 'ett notställ'                                       if rnd < 85
    return 'en kista'                                           if rnd < 90
    return 'en matta'                                           if rnd < 95
    return 'ett verktygsskåp'
  end
  
  # Tabell 17.2 - Verktyg
  def verktyg(med_niva = true)
    return "#{self.verktyg(false)} (#{@scenario.plats.historie_niva}-nivå)" if med_niva
    rnd = rand(91) # 92-00 bestämmer Galactic Overlord själv
    return 'en hyvel'                                         if rnd < 2
    return 'en kniv'                                          if rnd < 4
    return 'en tumstock'                                      if rnd < 6
    return 'en borrmaskin'                                    if rnd < 8
    return 'ett släpvinkeldrag'                               if rnd < 10
    return 'en fräs'                                          if rnd < 12
    return 'en svarv'                                         if rnd < 14
    return 'en svets'                                         if rnd < 16
    return 'en lödkolv'                                       if rnd < 18
    return 'en räknesticka'                                   if rnd < 20
    return 'en såg'                                           if rnd < 22
    return 'en ljusbåge'                                      if rnd < 24
    return 'en röntgengenerator'                              if rnd < 26
    return "en strålbasun (#{@scenario.stralar.slumpa})"      if rnd < 28
    return 'en laserkniv'                                     if rnd < 30
    return 'ett ekolod'                                       if rnd < 32
    return 'en radar'                                         if rnd < 34
    return 'en fjäderspännare'                                if rnd < 36
    return 'en värmeugn'                                      if rnd < 38
    return 'en blåsbälg'                                      if rnd < 40
    return 'en vinkelslip'                                    if rnd < 43
    return 'en motorsåg'                                      if rnd < 46
    return 'en sågklinga'                                     if rnd < 49
    return 'en ishacka'                                       if rnd < 52
    return "en PSI-förstärkare (#{@scenario.psi.slumpa})"     if rnd < 55
    return 'en raketrengörare'                                if rnd < 57
    return 'en skrivmaskin'                                   if rnd < 59
    return 'en hammare'                                       if rnd < 61
    return 'en kofot'                                         if rnd < 63
    return 'en vakuumpump'                                    if rnd < 65
    return "en strålkristall (#{@scenario.stralar.slumpa})"   if rnd < 67
    return 'laboratorieutrustning'                            if rnd < 70
    return 'ett mikroskop'                                    if rnd < 72
    return 'en kikare'                                        if rnd < 74
    return 'ett teleskop'                                     if rnd < 76
    return 'ett tortyrredskap'                                if rnd < 78
    return 'tidsreseutrustning'                               if rnd < 80
    return 'måleriutrustning'                                 if rnd < 82
    return "en strålinställare (#{@scenario.stralar.slumpa})" if rnd < 84
    return 'en stencilapparat'                                if rnd < 86
    return 'en press'                                         if rnd < 88
    return 'ett städ'                                         if rnd < 89
    return 'en hammare'                                       if rnd < 90
    return 'en kofot'
  end
end
