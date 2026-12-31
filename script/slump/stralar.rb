# Tabell 28 - Strålar
class Stralar < Tabell
  STRALTYPER = ['Kärleks','Jordbävnings','Teleportations','Döds','Döds','Döds','Värme','Kyl','Pest','Hypnos','Flygnings','Intelligensgivar','Intelligenssugar','Förstelnings','Ljus',
                'Gravitations','Maser','X','Lasso','Livsenergi',
                'Antigravitations','Radioktivitets','Orgon','Röntgen','Frys','Energi','Elektricitets','Kraft','Svaghets','Förvirrings','Galenskaps','Förstorings','Förminskning',
                'Tanke','Laser','Explosions','Traktor- (attraktions, knuff eller drag)','Uran','Svart ljus','Föryngrings','Föråldrings','Tids','Skyddsfälts','Reklam','Dröm',
                'Osynlighets','Röntgen','Antistrål','Purpur','Mutations','Stress','Lugnande','Aggresivitetsskapande','Glädje']
  
  # Tabell 28 - strålar
  def slumpa
#34-35 Slump [Tab. 20.6]
    return 'Ondskestrålar (-2 HjP/påverkan)' if rand(100) < 2
    return 'Förvandlings till ' + @scenario.ny_ras.name + '-strålar' if rand(100) < 3
    return 'Strålar som ger ' + @scenario.psi.slumpa + ' som PSI-kraft' if rand(100) < 3
    
    out   = @scenario.magi.slumpa(true).capitalize if rand(100) < 3
    out ||= @scenario.musik.slumpa.capitalize   if rand(100) < 3
    out ||= @scenario.annan_handelse.kanslor.capitalize if rand(100) < 3
    out ||= @scenario.mutation.mutationsperiod + ' ' + @scenario.mutation.slumpa if rand(100) < 3

    rays = STRALTYPER
    
    out ||= rays.sample
    out += '- och ' + rays.sample if rand(100) < 10
    return out + '-strålar'
  end
end
