# Tabell 3 - Krig
# Krig är ofta förekommande
class Krig
  attr_accessor :type, :parter, :antal_parter, :antal_sidor, :orsak, :plats, :kommentar
  
  MAX_BESKRIVNA_PARTER = 4 # Fler parter än så räknas bara upp
  
  def initialize(scenario)
    @scenario = scenario
    @type = ['Krig','Krig','Krig','Krig','Inbördeskrig','Krig som egentligen är ett missförstånd','Hemligt krig','Krig som dom deltagande inte känner till'].sample
    @antal_parter, @kommentar = @scenario.antal_parter
    @parter      = Array.new([@antal_parter, MAX_BESKRIVNA_PARTER].min){ self.part }
    @antal_sidor = @scenario.antal_sidor(@antal_parter)
    @orsak       = @scenario.krigsorsak
    @plats       = @scenario.plats
  end
  
  # Tabell 3.2 - Parter
  def part
    return "#{@scenario.ras}. De är #{@scenario.parttyp} och strider med #{@scenario.krigsmateriel}"
  end
  
  # Kriget som en lista med färdiga meningar
  def to_meningar
    lines = ["#{@type} pågår", "Platsen är #{@plats}"]
    lines << @kommentar if @kommentar.present?
    @parter.each_with_index do |part, i|
      lines << (@parter.length == 1 ? "Den enda parten är #{part}" : "Part #{i+1} är #{part}")
    end
    fler = @antal_parter - @parter.length
    lines << "Dessutom deltar #{fler} #{fler == 1 ? 'part' : 'parter'} till" if fler > 0
    lines << (@antal_sidor == 0 ? 'Alla slåss mot alla' : "Parterna slåss på #{@antal_sidor} sidor") if @antal_parter > 2
    lines << "Orsaken är att #{@orsak}" if @orsak =~ /\A(parterna|någon|en katastrof|en av parterna)/
    lines << "Orsaken är #{@orsak}"     unless @orsak =~ /\A(parterna|någon|en katastrof|en av parterna)/
    return lines.map{|line| @scenario.mening(line)}
  end
  
  def to_a
    return self.to_meningar
  end
  
  def to_s
    return self.to_a.join("\r\n")
  end
end
