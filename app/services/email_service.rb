class EmailService
  class EmailError < StandardError; end
  
  def send_email(to_address, subject, body)
    Rails.logger.info "Envoi email à: #{to_address}"
    
    # Simulation d'envoi d'email
    if Rails.env.development?
      Rails.logger.info "DEV - Email envoyé à #{to_address}: #{subject}"
      puts "=== EMAIL SIMULÉ ==="
      puts "À: #{to_address}"
      puts "Sujet: #{subject}"
      puts "Corps: #{body}"
      puts "===================="
    end
    
    # Simulation d'erreurs aléatoires pour les tests (20% de chance)
    if rand(100) < 20
      raise EmailError, "Erreur simulation envoi email"
    end
    
    true
  end
end