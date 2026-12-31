# Tabell 21 - Mutationer
class Mutation < Tabell
  # Tabell 21 - Mutation
  def slumpa
    return self.mutera + ' ' + self.mutationstid
  end
  
  def mutera
    rnd = rand 113
    return 'Mutera storleken'                                                             if rnd < 6
    return 'Mutera färgen'                                                                if rnd < 14
    return "Mutera längden på #{self.kroppsdel}"                                          if rnd < 35
    return "Mutera fler eller färre #{self.kroppsdel}"                                    if rnd < 48
    return "Mutera lukt"                                                                  if rnd < 50
    return "Mutera synen"                                                                 if rnd < 53
    return "Mutera läten"                                                                 if rnd < 55
    return "Mutera utsöndringar"                                                          if rnd < 57
    return "Mutera fram utsöndringar av #{@scenario.rymdraket.material_floating}"         if rnd < 58
    return "Transmutera #{self.kroppsdel} till #{@scenario.rymdraket.material_hard}"      if rnd < 68
    return "Mutera hårdheten"                                                             if rnd < 71
    return "Mutera huden till #{@scenario.rymdraket.material_hard}"                       if rnd < 73
    return "Mutera fram egenskapen #{@scenario.psi.slumpa}"                               if rnd < 75
    return "Mutera fram egenskaperna #{@scenario.psi.slumpa} och #{@scenario.psi.slumpa}" if rnd < 77
    return "Mutera till sig #{@scenario.magi.slumpa(true)}"                               if rnd < 82
    return "Omforma #{self.kroppsdel} till vapen"                                         if rnd < 86
    return "Omforma #{self.kroppsdel} till verktyg (#{@scenario.sak.verktyg(false)})"     if rnd < 89
    return "Omforma hela kroppen till vad som helst"                                      if rnd < 91
    return "Omforma kroppen till #{@scenario.sak.slumpa(false)}"                          if rnd < 94
    return "Imitera annan människa"                                                       if rnd < 99
    return "Omforma hela kroppen och imitera en #{@scenario.djur.slumpa(true)}"           if rnd < 103
    return "Omforma rösten och imitera en #{@scenario.djur.slumpa(true)}"                 if rnd < 105
    return "Omforma hela kroppen och imitera en #{@scenario.random_ras(true).name}"       if rnd < 108
    monster = Monster.overnat_varelse(:scenario => @scenario) 
    return "Omforma hela kroppen och imitera en #{monster.typ}"
  end
  
  # Tabell 21.1 - Kroppsdelar
  def kroppsdel
    rnd = rand 110
    return "armar"               if rnd < 7
    return "framdrivningsorgan"  if rnd < 14
    return "hår, fjäll el dyl"   if rnd < 20
    return "händer"              if rnd < 26
    return "centrala nervsystem" if rnd < 32
    return "tentakler"           if rnd < 38
    return "svans"               if rnd < 44
    return "huvud"               if rnd < 50
    return "matsmältningsorgan"  if rnd < 56
    return "andningsorgan"       if rnd < 62
    return "ögon"                if rnd < 68
    return "sinnesorgan"         if rnd < 74
    return "tänder"              if rnd < 80
    return "klor eller naglar"   if rnd < 86
    return "skinn eller hud"     if rnd < 93
    return "benstrukturer"       if rnd < 100
    return "hjärta"              if rnd < 104
    return "antenner"            if rnd < 106
    return "huden"
  end
  
  # Tabell 21.2 - Mutanthållbarhet
  def mutationstid
    rnd = rand 100
    return "lika länge som det tog att mutera"       if rnd < 5
    return "dubbelt så länge som det tog att mutera" if rnd < 10
    return "som slutar efter en användning"          if rnd < 15
    return "i 1/2 min"                               if rnd < 20
    return "i 5 min"                                 if rnd < 25
    return "i en halvtimma"                          if rnd < 29
    return "i en timma"                              if rnd < 31
    return "i en dag"                                if rnd < 35
    return "i en vecka"                              if rnd < 40
    return "i en månad"                              if rnd < 45
    return "i ett halvår"                            if rnd < 50
    return "som har permanent verkan"                if rnd < 75
    return "och det verkar tills mutanten vill upphäva det"
  end
  
  def mutationsperiod
    rnd = rand 64
    return "en gång om dagen"                                if rnd < 4
    return "två gånger om dagen"                             if rnd < 8
    return "en gång i timman"                                if rnd < 12
    return "en gång i veckan"                                if rnd < 16
    return "en gång i månaden"                               if rnd < 20
    return "en gång om året"                                 if rnd < 24
    return "vid fara"                                        if rnd < 28
    return "när skadad"                                      if rnd < 30
    return "när det är fullmåne"                             if rnd < 32
    return "när månen inte syns"                             if rnd < 34
    return "med en timmas vila efteråt"                      if rnd < 38
    return "med en minuts vila efteråt"                      if rnd < 42
    return "efter att ha ätit"                               if rnd < 46
    return "efter att ha sovit"                              if rnd < 50
    return "efter en längre vila"                            if rnd < 54
    return "i närheten av " + AnnanHandelse::FEELINGS.sample if rnd < 58
    return "vid ljudet av #{@scenario.musik.slumpa}"         if rnd < 60
    return "vid tillbedjan av " + @scenario.overnaturligt.ond_gud
  end
end
