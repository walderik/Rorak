# Tabell 16 - Djur
class Djur < Tabell
  EGENSKAPER_SINGULAR = %w{stor liten jättestor jätteliten gigantisk blixtsnabb svart vit aggresiv lätttränad giftig flytande lång högljudd slemmig grön
                           blå självlysande superintelligent intelligen talande kiselbaserad jungfrufödd frätande konstgjord}
  EGENSKAPER_PLURAL = %w{stora små jättestora jättesmå gigantiska blixtsnabba svarta vita aggresiva lättränade giftiga flytande långa högljudda slemmiga gröna
                         blåa självlysande superintelligenta intelligenta talande kiselbaserade jungfrufödda frätande konstgjorda}
  ANNAT_DJUR_SINGULAR = ['talande växt','orm','fågel','groda','nyttig mikrob','padda','sköldpadda','struts','hök','kräfta']
  ANNAT_DJUR_PLURAL = ['talande växter','ormar','fåglar','grodor','nyttiga mikrober','paddor','sköldpaddor','strutsar','hökar','kräftor']
  DAGGDJUR_SINGULAR = %w{gris elefant häst rovdjur gnagare val apa apmänniska grottmänniska hund katt ekorre flygekorre fladdermus hjort älg mus
                         ko björn gris känguru pungdjur koala lämmel flodhäst råtta näbbdjur räv delfin lämmel varg hyena tiger}
  DAGGDJUR_PLURAL = %w{grisar elefanter hästar rovdjur gnagare valar apor apmänniskor grottmänniskor hundar katter ekorrar flygekorrar fladdermös hjortdjur älgar möss
                       kor björnar grisar kängurur pungdjur koalor lämlar flodhästar råttor näbbdjur rävar delfiner lämlar vargar hyenor tigrar}
  URTIDSDJUR_SINGULAR = ['brontosaurus','stegosaurus','underjordisk ödla','jätteödla','tyrannosaurus rex','flygödla','trilobit','jättesengångare','mammut','sabeltandad tiger',
                         'godzilla', '%{livsaskadning} drake','korallrev','sjöodjur','pytonorm','flygödla','jätteapa','myskoxe','urslem','svampman','jättekobra']
  URTIDSDJUR_PLURAL = ['brontosaurusar','stegosaurusar','underjordiska ödlor','jätteödlor','tyrannosaurus rexar','flygödlor','trilobiter','jättesengångare','mammutar','sabeltandade tigrar',
                       'godzillor','%{livsaskadning} drakar','korallrev','sjöodjur','pytonormar','flygödlor','jätteapor','myskoxar','urslem','svampmän','jättekobror']
  INSEKTER_SINGULAR = ['myrvarelse','bi','geting','skalbagge','larvliknande-kryp','gråsugga','kackerlacka','fjäril','gräshoppa','bönsyrsa','silverfisk','loppa','fluga','spindel','skorpion',
                       'hummaniod insekt','fästing','termit','araknid','mask','myr-humaniod','silverfisk','gråsugga','dyngbagge','dagslända','tvestjärt',
                       'mal','bokmal','lus','tusenfoting']
  INSEKTER_PLURAL = ['myrvarelser','bin','getingar','skalbaggar','larvliknande-kryp','gråsuggor','kackerlackor','fjärilar','gräshoppor','bönsyrsor','silverfiskar','loppor','flugor','spindlar',
                     'skorpioner','hummanioda insekter','fästingar','termiter','araknider','maskar','myr-humanoider','silverfiskar','gråsuggor','dyngbaggar','dagsländor','tvestjärtar',
                     'malar','bokmalar','löss','tusenfotingar']
  FISKAR_SINGULAR = ['tonfisk','valhaj','haj','ål','gädda','muräna','piraya','guldfisk','lax','flygfisk','slamkrypare','åttaarmad bläckfisk','tioarmad bläckfisk',
                     'tonfisk','svärdsfisk','nejonöga','elektrisk ål','marulk','sjöstjärna','manta']
  FISKAR_PLURAL = ['tonfiskar','valhajjar','hajjar','ålar','gäddor','muränor','pirayor','guldfiskar','laxar','flygfiskar','slamkrypare','åttaarmade bläckfiskar','tioarmade bläckfiskar',
                   'tonfiskar','svärdfiskar','nejonögon','elektriska ålar','marulkar','sjöstjärnor','mantor']
  
  # Tabell 16
  def slumpa(singular = true)
    singulars = [self.annat_djur(singular),self.fisk(singular),self.mamalian(singular),self.insekt(singular),self.urtidsdjur(singular)]
    plurals   = [self.annat_djur(singular),self.fisk(singular),self.mamalian(singular),self.insekt(singular),self.urtidsdjur(singular)]
    prefix_s = EGENSKAPER_SINGULAR
    prefix_p = EGENSKAPER_PLURAL
    namn = singular ? singulars.sample : plurals.sample
    if rand(100) < 25
      namn = (singular ? prefix_s.sample : prefix_p.sample) + ' ' + namn
      namn = (singular ? prefix_s.sample : prefix_p.sample) + ' och ' + (singular ? prefix_s.sample : prefix_p.sample) + ' ' +namn if rand(100) < 25
      namn = 'mycket ' + namn if rand(100) < 25
    end
    return namn
  end
  
  def annat_djur(singular)
    singulars = ANNAT_DJUR_SINGULAR
    plurals   = ANNAT_DJUR_PLURAL
    return singular ? singulars.sample : plurals.sample
  end
  
  # Tabell 16.1
  def mamalian(singular)
    singulars = DAGGDJUR_SINGULAR 
    plurals = DAGGDJUR_PLURAL
    return singular ? singulars.sample : plurals.sample
  end
  
  # Tabell 16.2
  def urtidsdjur(singular)
    singulars = Tabell.fyll(URTIDSDJUR_SINGULAR, :livsaskadning => Bem.livsaskadning(@scenario, true))
    plurals = Tabell.fyll(URTIDSDJUR_PLURAL, :livsaskadning => Bem.livsaskadning(@scenario, false))
    return singular ? singulars.sample : plurals.sample
  end
  
  # Tabell 16.3
  def insekt(singular)
    singulars = INSEKTER_SINGULAR
    plurals = INSEKTER_PLURAL
    return singular ? singulars.sample : plurals.sample
  end
  
  def fisk(singular)
    singulars = FISKAR_SINGULAR
    plurals   = FISKAR_PLURAL
    return singular ? singulars.sample : plurals.sample
  end
end
