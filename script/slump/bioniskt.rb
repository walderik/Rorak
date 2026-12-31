# Tabell 15 - Bioniska saker
class Bioniskt < Tabell
  # Tabell 15 - Bioniska saker. Utökad jämfört med boken, raderna från teleskopögat och nedåt är nya
  def slumpa
    rnd = rand(100)
    return 'en bionisk energiprocessor'                                       if rnd < 2
    return 'en bionisk rymdraket'                                             if rnd < 5
    return "en bionisk varelse av rasen #{@scenario.random_ras(nil, false).name}"              if rnd < 10
    return 'en bionisk hjärna'                                                if rnd < 16
    return 'ett bioniskt ben'                                                 if rnd < 20
    return 'en bionisk arm'                                                   if rnd < 24
    return 'en talmaskin'                                                     if rnd < 28
    return "en hand omvandlad till verktyg (#{@scenario.sak.verktyg(false)})" if rnd < 32
    return "en hand som skjuter #{@scenario.stralar.slumpa}"                  if rnd < 37
    return "ett bioniskt djur (#{@scenario.djur.slumpa(true)})"               if rnd < 46
    return 'ett metallskelett'                                                if rnd < 50
    return "en bionisk kroppsdel (#{@scenario.mutation.kroppsdel})"           if rnd < 56
    return "en miniatyriserad kroppsdel (#{@scenario.mutation.kroppsdel})"    if rnd < 61
    return "en annan bionisk sak (#{@scenario.sak.slumpa(false)})"            if rnd < 64
    return "en inympad skurk (#{@scenario.skurk.slumpa.name})"                if rnd < 66
    return 'ett teleskopöga som kan zooma in kanalerna på Mars'               if rnd < 68
    return 'ett röntgenöga (fungerar inte genom bly)'                         if rnd < 70
    return 'ett radioöra som ibland råkar ta in dansmusik'                    if rnd < 71
    return "ett radioöra som ibland råkar ta in #{@scenario.musik.slumpa}"    if rnd < 73
    return "en näsa som kan lukta sig till #{@scenario.stralar.slumpa}"       if rnd < 75
    return 'en inbyggd räknesticka i underarmen'                              if rnd < 77
    return 'en inopererad radiomottagare till en jättelik elektronhjärna'     if rnd < 80
    return 'ett atomdrivet hjärta som tickar hörbart'                         if rnd < 82
    return 'gälar för träsken och haven på Venus'                             if rnd < 84
    return 'raketfötter'                                                      if rnd < 86
    return 'magnetiska fotsulor'                                              if rnd < 88
    return "hud av #{@scenario.rymdraket.material_hard}"                      if rnd < 90
    return "blod utbytt mot #{@scenario.rymdraket.material_floating}"         if rnd < 92
    return "en extra kroppsdel (#{@scenario.mutation.kroppsdel}) från en varelse av rasen #{@scenario.random_ras(nil, false).name}" if rnd < 95
    return 'en självförstöringsmekanism som någon annan har knappen till'     if rnd < 97
    return "ett bioniskt hjälpmedel för #{@scenario.idrott.slumpa(false)}"
  end
end
