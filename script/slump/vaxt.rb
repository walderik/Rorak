# Växter. Egen tabell som inte finns i boken. Används av BeM, sak, fälla, rymdskurk, fobier och ofärdigheter
class Vaxt < Tabell
  # Ental och flertal
  VAXTER = [['träd','träd'],['växt','växter'],['svamp','svampar'],['blomma','blommor'],['köttätande växt','köttätande växter'],['lian','lianer'],['orkidé','orkidéer'],['ek','ekar'],
            ['gigantiskt träd','gigantiska träd'],['giftig murgröna','giftiga murgrönor'],['triffid','triffider'],['köttätande propellerplanta','köttätande propellerplantor'],
            ['raketväxt','raketväxter'],['kaktus','kaktusar'],['alruna','alrunor'],['ormbunke','ormbunkar'],['slingerväxt från Venus','slingerväxter från Venus'],
            ['månros','månrosor'],['kannibaltomat','kannibaltomater'],['vandrande pil','vandrande pilar'],['tistel','tistlar'],['pumpa','pumpor'],['sporsvamp','sporsvampar'],
            ['maskros','maskrosor'],['flugfälla','flugfällor'],['tulpan','tulpaner'],['kanalväxt från Mars','kanalväxter från Mars'],['skrikande morot','skrikande morötter'],
            ['törnbuske','törnbuskar'],['gråtande granplanta','gråtande granplantor'],['dvärgbjörk','dvärgbjörkar'],['jättelik solros','jättelika solrosor']]
  
  EGENSKAPER = %w(stor jättestor giftig självlysande talande telepatisk slemmig sjungande radioaktiv illaluktande hypnotiserande kiselbaserad svart blodröd aggressiv
                  förförisk intelligent genomskinlig klängande blodtörstig väldoftande musikalisk)
  
  # En växt utan artikel: 'telepatisk kaktus', eller i plural 'telepatiska kaktusar'
  def slumpa(singular = true)
    ental, flertal = VAXTER.sample
    namn = singular ? ental : flertal
    return namn if rand(100) >= 30
    egenskap = EGENSKAPER.sample
    return Tabell.med_adjektiv(egenskap, namn) if singular
    return Tabell.plural(egenskap) + ' ' + namn
  end
  
  # Till exempel 'giftig kaktus'. Växter som redan är giftiga blir inte det två gånger
  def med_egenskap(egenskap)
    namn = self.slumpa
    return namn.start_with?(egenskap) ? namn : Tabell.med_adjektiv(egenskap, namn)
  end
end
