# Tabell 21 - Mutationer
class Mutation < Tabell
  # Tabell 21 - Mutation
  def slumpa
    return self.mutera + ' ' + self.mutationstid
  end
  
  def mutera
    rnd = rand 113
    return 'mutera storleken'                                                             if rnd < 6
    return 'mutera färgen'                                                                if rnd < 14
    return "mutera längden på #{self.kroppsdel}"                                          if rnd < 35
    return "mutera fler eller färre #{self.kroppsdel}"                                    if rnd < 48
    return "mutera lukten"                                                                  if rnd < 50
    return "mutera synen"                                                                 if rnd < 53
    return "mutera sina läten"                                                                 if rnd < 55
    return "mutera utsöndringar"                                                          if rnd < 57
    return "mutera fram utsöndringar av #{@scenario.rymdraket.material_floating}"         if rnd < 58
    return "transmutera #{self.kroppsdel} till #{@scenario.rymdraket.material_hard}"      if rnd < 68
    return "mutera hårdheten"                                                             if rnd < 71
    return "mutera huden till #{@scenario.rymdraket.material_hard}"                       if rnd < 73
    return "mutera fram egenskapen #{@scenario.psi.slumpa}"                               if rnd < 75
    return "mutera fram egenskaperna #{@scenario.psi.slumpa} och #{@scenario.psi.slumpa}" if rnd < 77
    return "mutera till sig #{@scenario.magi.slumpa(true)}"                               if rnd < 82
    return "omforma #{self.kroppsdel} till vapen"                                         if rnd < 86
    return "omforma #{self.kroppsdel} till verktyg (#{@scenario.sak.verktyg(false)})"     if rnd < 89
    return "omforma hela kroppen till vad som helst"                                      if rnd < 91
    return "omforma kroppen till #{@scenario.sak.slumpa(false)}"                          if rnd < 94
    return "imitera en annan människa"                                                       if rnd < 99
    return "omforma hela kroppen och imitera #{Tabell.en(@scenario.djur.slumpa(true))}"           if rnd < 103
    return "omforma rösten och imitera #{Tabell.en(@scenario.djur.slumpa(true))}"                 if rnd < 105
    return "omforma hela kroppen och imitera en varelse av rasen #{@scenario.random_ras(true).name}"       if rnd < 108
    monster = Monster.overnat_varelse(:scenario => @scenario) 
    return "omforma hela kroppen och imitera #{Tabell.en(monster.typ_text)}"
  end
  
  # Tabell 21.1 - Kroppsdelar
  def kroppsdel
    rnd = rand 110
    return "armar"               if rnd < 7
    return "framdrivningsorgan"  if rnd < 14
    return "hår, fjäll eller dylikt" if rnd < 20
    return "händer"              if rnd < 26
    return "centrala nervsystem" if rnd < 32
    return "tentakler"           if rnd < 38
    return "svansar"               if rnd < 44
    return "huvuden"               if rnd < 50
    return "matsmältningsorgan"  if rnd < 56
    return "andningsorgan"       if rnd < 62
    return "ögon"                if rnd < 68
    return "sinnesorgan"         if rnd < 74
    return "tänder"              if rnd < 80
    return "klor eller naglar"   if rnd < 86
    return "skinn eller hud"     if rnd < 93
    return "benstrukturer"       if rnd < 100
    return "hjärtan"              if rnd < 104
    return "antenner"            if rnd < 106
    return "huden"
  end
  
  # Tabell 21.2 - Mutanthållbarhet
  def mutationstid
    rnd = rand 100
    return "lika länge som det tog att mutera"       if rnd < 5
    return "dubbelt så länge som det tog att mutera" if rnd < 10
    return "för en enda användning"         if rnd < 15
    return "i en halv minut"                              if rnd < 20
    return "i 5 minuter"                                if rnd < 25
    return "i en halvtimme"                          if rnd < 29
    return "i en timme"                              if rnd < 31
    return "i en dag"                                if rnd < 35
    return "i en vecka"                              if rnd < 40
    return "i en månad"                              if rnd < 45
    return "i ett halvår"                            if rnd < 50
    return "permanent"                if rnd < 75
    return "tills mutanten själv vill upphäva det"
  end
  
  def mutationsperiod
    rnd = rand 64
    return "en gång om dagen"                                if rnd < 4
    return "två gånger om dagen"                             if rnd < 8
    return "en gång i timmen"                                if rnd < 12
    return "en gång i veckan"                                if rnd < 16
    return "en gång i månaden"                               if rnd < 20
    return "en gång om året"                                 if rnd < 24
    return "vid fara"                                        if rnd < 28
    return "vid skada"                                      if rnd < 30
    return "när det är fullmåne"                             if rnd < 32
    return "när månen inte syns"                             if rnd < 34
    return "med en timmes vila efteråt"                      if rnd < 38
    return "med en minuts vila efteråt"                      if rnd < 42
    return "efter att ha ätit"                               if rnd < 46
    return "efter att ha sovit"                              if rnd < 50
    return "efter en längre vila"                            if rnd < 54
    return "i närheten av " + AnnanHandelse::FEELINGS.sample if rnd < 58
    return "vid ljudet av #{@scenario.musik.slumpa}"         if rnd < 60
    return "vid tillbedjan av " + @scenario.overnaturligt.gudanamn
  end
end
