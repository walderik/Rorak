# Lite större begrepp som bara är en typ. Inte en specifik planet
class HimlaKropp
  attr_accessor :typ, :planet
  HIMLAKROPPAR = ["en röd sol", "en jättestjärna", 'en supernova','en vanlig sol', 'en vanlig stjärna', 'ett system av %{antal} solar',
                  "ett svart hål",'en asteroid av sten','en hotfull komet','en dvärgplanet',
                  "en nebulosa",'en iskomet','en eldkomet','en stor asteroid','en liten asteroid','en kringflygande hög av skrot','en planetoid','ett asteroidbälte']
  

  def HimlaKropp.random(scenario, planet=nil)
    return HimlaKropp.new(scenario, planet).typ
  end

  def initialize(scenario, planet=nil)
    @scenario = scenario
    @planet = planet if planet.present?
    @typ = self.get_type
  end
  
  def to_a
    out = [@typ]
    return out
  end
  
  def to_s
    return self.to_a.join("\r\n")
  end
  
  def get_type
    @planet ||= @scenario.random_planet              if rand(100) < 25
    return "#{@planet.planettyp} (#{@planet.name})"  if @planet.present?
    return "en stjärna som sänder ut #{@scenario.stralar.slumpa}" if rand(100) < 5
    return "en månggenerationsrymdraket (#{@scenario.rymdraket.slumpa})" if rand(100) < 4
    options ||= Tabell.fyll(HIMLAKROPPAR, :antal => (rand(6)+2))
    options << 'en asteroid av ' + @scenario.rymdraket.material_hard
    options << 'en komet av fryst ' + @scenario.rymdraket.material_floating
    return options.sample
  end
end