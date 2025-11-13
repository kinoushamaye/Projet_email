class IdempotencyService
  class IdempotencyError < StandardError; end
  
  def process_once(idempotency_key)
    return yield if idempotency_key.blank?
    
    is_new = ProcessedJob.register_idempotent!(idempotency_key)
    
    if is_new
      Rails.logger.info "Nouveau job traité: #{idempotency_key}"
      yield
    else
      Rails.logger.info "Job dupliqué ignoré: #{idempotency_key}"
      :duplicate
    end
  rescue => e
    Rails.logger.error "Erreur idempotence: #{e.message}"
    raise IdempotencyError, "Service temporairement indisponible"
  end
end