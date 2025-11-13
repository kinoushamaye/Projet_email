class EmailJob < ApplicationRecord
  validates :to_address, :subject, :body, presence: true
  validates :idempotency_key, uniqueness: true, allow_nil: true
  
  enum status: {
    pending: 0,
    processing: 1, 
    sent: 2,
    failed: 3,
    duplicate: 4
  }
  
  before_create :generate_idempotency_key
  
  private
  
  def generate_idempotency_key
    return if idempotency_key.present?
    
    content = "#{to_address}:#{subject}:#{Time.current.to_i}"
    self.idempotency_key = Digest::SHA256.hexdigest(content)
  end
end