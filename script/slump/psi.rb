# Tabell 26 - PSI-egenskaper
class Psi < Tabell
  PSI_EGENSKAPER = ['Höra avlägsna röster','Höra hjälpande röster','Prekognition (se viktiga händelser i framtiden)','Sanndrömmar','ESP','Höra radiovågor',
                    'Transmutation (förvandla saker till en annan sak)','Se andar','Hypno-suggestioner','Telepati','Telepati','Telepati','Telepati',
                    'Clairvoyante (se avlägsna föremål eller händelser)','Psykokinesi (förflytta föremål)','Fysisk skyddssköld','Psykisk skyddsköld',
                    'Psykisk attack','Göra föremål heta/kalla','Deja vu (framtidsminne)','Paraoptik (se med huden)','Framkalla poltergeists','Levitation (sväva)',
                    'Psykometri (läsa en saks historia eller ägare genom beröring)','Psykopyretik (tända eld på saker)','Göra sig osynlig',
                    'Tankebilder (ta fotografier av andar eller osynliga väsen)', 'Tur eller otursmanipulator','Kreativitet (skapa grejer ur intet, av ingenting)',
                    'Okänslig för smärta','Behöver ej mat, dryck eller annat bränsle','Teleportation','Teleportation',
                    'Påverka centrala kroppsfunktioner, som t ex puls eller andning','Skicka ut hallucinationer','Spränga föremål med tanken',
                    'Spränga varelser med tanken','Få folks hjärnor att koka','Mesmerism, animalisk magnetism','Fantastisk charm','Stigmatisering']
  
  # Tabell 26 - PSI-egenskap
  def slumpa
    return PSI_EGENSKAPER.sample
  end
  
  # Flera PSI-egenskaper i samma text
  def flera(antal)
    return Array.new(antal){ self.slumpa }.uniq.join(' och ')
  end
end
