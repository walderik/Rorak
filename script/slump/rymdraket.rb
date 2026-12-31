# Tabell 13 - Rymdraket
class Rymdraket
  attr_accessor :storlek, :framdrivning, :alder, :attributes
  
  def initialize(scenario)
    @scenario     = scenario
    @storlek      = self.get_storlek
    @framdrivning = @scenario.framdrivning
    @alder        = @scenario.alder
    @attributes   = Array.new(rand(3)+1){ @scenario.rymdraket_attribut }.uniq
  end
  
  # Hela raketen som en fras som går att använda mitt i en mening
  def to_s
    egenskaper = ["drivs med #{@framdrivning}"] + @attributes
    sist = egenskaper.pop
    # Åldrar som 'från framtiden' passar bäst efter ordet rymdraket
    return "en #{@storlek} rymdraket #{@alder} som #{egenskaper.join(', ')} och #{sist}" if @alder.start_with?('från')
    return "en #{@alder}, #{@storlek} rymdraket som #{egenskaper.join(', ')} och #{sist}"
  end
  
  # Tabell 20.1 - Storlek
  def get_storlek
    rnd = rand(100)
    return 'odefinierbart stor' if rnd < 3
    return 'storleksväxlande'   if rnd < 10
    return 'mikroskopisk'       if rnd < 18
    return 'pytteliten'         if rnd < 29
    return 'liten'              if rnd < 43
    return 'medelstor'          if rnd < 59
    return 'stor'               if rnd < 72
    return 'jättelik'           if rnd < 82
    return 'gigantisk'          if rnd < 90
    return 'mer än gigantisk'   if rnd < 97
    return 'immateriell'
  end
end
