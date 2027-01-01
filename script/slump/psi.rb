# Tabell 26 - PSI-egenskaper
class Psi < Tabell
  PSI_EGENSKAPER = ['höra avlägsna röster','höra hjälpande röster','prekognition (se viktiga händelser i framtiden)','sanndrömmar','ESP','höra radiovågor',
                    'transmutation (förvandla saker till en annan sak)','se andar','hypno-suggestioner','telepati','telepati','telepati','telepati',
                    'clairvoyante (se avlägsna föremål eller händelser)','psykokinesi (förflytta föremål)','fysisk skyddssköld','psykisk skyddssköld',
                    'psykisk attack','göra föremål heta/kalla','deja vu (framtidsminne)','paraoptik (se med huden)','framkalla poltergeists','levitation (sväva)',
                    'psykometri (läsa en saks historia eller ägare genom beröring)','psykopyretik (tända eld på saker)','göra sig osynlig',
                    'tankebilder (ta fotografier av andar eller osynliga väsen)', 'manipulera tur och otur','kreativitet (skapa grejer ur intet, av ingenting)',
                    'stänga av smärta','klara sig utan mat, dryck och annat bränsle','teleportation','teleportation',
                    'påverka centrala kroppsfunktioner, som till exempel puls eller andning','skicka ut hallucinationer','spränga föremål med tanken',
                    'spränga varelser med tanken','få folks hjärnor att koka','mesmerism (animalisk magnetism)','fantastisk charm','stigmatisering']
  
  # Tabell 26 - PSI-egenskap
  def slumpa
    return PSI_EGENSKAPER.sample
  end
  
  # Flera PSI-egenskaper i samma text
  def flera(antal)
    return Tabell.lista(Array.new(antal){ self.slumpa }.uniq)
  end
end
