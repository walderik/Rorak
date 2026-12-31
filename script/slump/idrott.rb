# Tabell 22 - Idrotter
class Idrott < Tabell
  IDROTTER = ['snottboll','ishockey','landhockey','brottning','vattenpolo','retorik','stöld','kassaskåpsöppning','skytte','megabiljard','planettennis/ping-pong','pilkastning',
              'utrotning','kreativ konst','fäktning','simning','balansering','basket','planetbasket','pingis','orientering','konstsim','gymnastik','matematik','svampplockning',
              'shopping','bågskytte','cykling','tennis','volleyboll','beachvolleyboll','basket','golf','badminton','surfing','meditation','tyngdlyftning','kurragömma','boxning',
              'gång','långlopp','styrkelöpning','stadsplanering','kanot','judo','karate','konstsim','femkamp','rodd','höjdhopping','kulstötning','dragkamp','rodel','spjutkastning',
              'löpning']
  BOLLSPORTER = ['amerikansk fotboll','spaceball','australiensisk fotboll','rugby','polo','korpboll','planetboll','gatufotboll','cykelboll','kraftfotboll','medicinboll','byfotboll',
                 'anarkistboll','pärl','fotboll','fotboll','spökboll','hinderfotboll','femmannafotboll','raketboll','inomhusfotboll','strandfotboll','mongolisk fotboll']
  
  # Tabell 22 - Idrotter
  # bioniskt = false ger aldrig bioniska hjälpmedel, det används när idrotten själv står i tabell 15
  def slumpa(bioniskt = true)
    rnd = rand 120
    sp   = self.cricket                                      if rnd < 4
    sp ||= self.fotboll                                      if rnd < 10                           
    sp ||= "kapplöpning med #{@scenario.djur.slumpa(false)}" if rnd < 15
    sp ||= "skicklighet i #{@scenario.psi.slumpa}-psi"       if rnd < 18
    sp ||= @scenario.djur.slumpa(true)+'-dressyr'            if rnd < 22
    sp ||= self.skidsport                                    if rnd < 27
    sp ||= 'raketkapplöpning'                                if rnd < 33 && rnd >= 30
    sp ||= "surfing på #{@scenario.stralar.slumpa}"          if rnd < 30
    sp ||= "dueller i #{@scenario.magi.slumpa(true)}"        if rnd < 36
    sp ||= IDROTTER.sample  
    sp = 'teräng'+sp  if rand(100) < 5
    if rand(100) < 10
      sp = 'proffs'+sp
    elsif rand(100) < 5
      sp = 'amatör'+sp
    end
    sp = 'mega'+sp    if rand(100) < 5
    sp = 'extrem '+sp if rand(100) < 5
    sp = 'improviserad '+sp if rand(100) < 3
    sp = 'mixed '+sp if rand(100) < 5
    sp = sp + " med bioniskt hjälpmedel (#{@scenario.bioniskt.slumpa})" if bioniskt && rand(100) < 4
    sp = sp + ' från ' + @scenario.plats.land_el_planet if rand(100) < 5
    return sp
  end
  
  # Tabell 22.1 - Cricket typer
  def cricket
    rnd = rand 110
    return 'brännboll' if rnd < 17
    return 'cricket'   if rnd < 24
    return 'baseboll'  if rnd < 41
    return 'brockian ultra-cricket'  if rnd < 67
    return 'softball'  if rnd < 83
    return 'pärk'      if rnd < 100
    return 'dodgeball'
  end
  
  # Tabell 22.2 - Fotboll
  def fotboll
    rnd = rand 110
    return "fotboll som det spelades på #{@scenario.plats.historie_niva} nivån" if rnd < 5
    return @scenario.djur.slumpa(false)+'-polo'                                 if rnd < 10
    return @scenario.random_ras(nil, false).name+'-fotboll'                     if rnd < 15
    return @scenario.magi.slumpa(true)+'-fotboll'                               if rnd < 20
    return @scenario.psi.slumpa+'-psi förstärkt fotboll'                        if rnd < 25
    return self.cricket                                                         if rnd < 30
    fb = BOLLSPORTER.sample
    return 'cykel'+fb if rand(100) < 5
    return fb
  end
  
  # Tabell 22.3 - Skidsporter
  def skidsport
    rnd = rand 135
    return "slalom"                                             if rnd < 6
    return "längdskidor"                                        if rnd < 12
    return "backhoppning"                                       if rnd < 18
    return "hastighetstävlan på skidor"                         if rnd < 24
    return "störtlopp"                                          if rnd < 31
    return "#{self.fotboll} på skidor"                          if rnd < 35
    return "skid-#{self.cricket}"                               if rnd < 41
    return "skidorientering"                                    if rnd < 47
    return "skidskytte"                                         if rnd < 53
    return "skidtolkning bakom " + @scenario.djur.slumpa(false) if rnd < 59
    if rnd < 65
      txt = self.skidsport
      while txt.include?('vatten') do
        txt = self.skidsport
      end
      return 'vatten'+txt
    end
    return "raketskidor som drivs med #{@scenario.rymdraket.framdrivning}" if rnd < 72
    return 'skidbrottning'                                                 if rnd < 78
    return 'puckelpiståkning'                                              if rnd < 83
    return 'trickhoppning med skidor'                                      if rnd < 88
    return 'snowboardslalom'                                               if rnd < 94
    return 'snödekorationer'                                               if rnd < 100
    return 'skidcross'                                                     if rnd < 105
    return 'terängskidåkning'                                              if rnd < 110
    return 'snöänglar'                                                     if rnd < 115
    return 'skiddykning'                                                   if rnd < 120
    if rnd < 125
      txt = self.skidsport
      while txt.include?('parallell') do
        txt = self.skidsport
      end
      return 'parallell'+txt
    end
    return 'skidkamp'                   if rnd < 130
    if rnd < 135
      txt = self.skidsport
      while txt.include?('stafett') do
        txt = self.skidsport
      end
      return 'stafett'+txt
    end
  end
end
