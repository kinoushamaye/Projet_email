class IdempotentEmailJob < ApplicationJob
  queue_as :default
  
  retry_on EmailService::EmailError, wait: 1.minute, attempts: 3
  
  def perform(email_job_id)
    email_job = EmailJob.find_by(id: email_job_id)
    unless email_job
      Rails.logger.error "EmailJob introuvable: #{email_job_id}"
      return
    end
    
    email_job.update!(status: :processing)
    
    idempotency_service = IdempotencyService.new
    email_service = EmailService.new
    
    begin
      result = idempotency_service.process_once(email_job.idempotency_key) do
        email_service.send_email(
          email_job.to_address,
          email_job.subject,
          email_job.body
        )
      end
      
      if result == :duplicate
        email_job.update!(status: :duplicate)
        Rails.logger.info "Email dupliqué ignoré: #{email_job.id}"
      else
        email_job.update!(status: :sent)
        Rails.logger.info "Email envoyé avec succès: #{email_job.id}"
      end
      
    rescue IdempotencyService::IdempotencyError => e
      # Erreur du service d'idempotence - retry plus tard
      email_job.update!(status: :pending)
      Rails.logger.error "Erreur idempotence job #{email_job.id}: #{e.message}"
      raise
    rescue EmailService::EmailError => e
      email_job.update!(status: :pending)
      Rails.logger.warn "Erreur envoi email job #{email_job.id}: #{e.message}"
      raise
    rescue => e
      email_job.update!(status: :failed, error_message: e.message)
      Rails.logger.error "Erreur inattendue job #{email_job.id}: #{e.message}"
    end
  end
end