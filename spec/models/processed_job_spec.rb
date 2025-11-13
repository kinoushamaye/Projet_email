require 'rails_helper'

RSpec.describe ProcessedJob, type: :model do
  it 'requiert une idempotency_key' do
    job = ProcessedJob.new(idempotency_key: nil)
    expect(job).not_to be_valid
  end
  
  it 'garantit l unicité de idempotency_key' do
    key = "test-key-123"
    ProcessedJob.create!(idempotency_key: key)
    
    duplicate = ProcessedJob.new(idempotency_key: key)
    expect(duplicate).not_to be_valid
  end
  
  describe '.register_idempotent!' do
    it 'retourne true pour une nouvelle clé' do
      result = ProcessedJob.register_idempotent!("new-key")
      expect(result).to be true
    end
    
    it 'retourne false pour une clé dupliquée' do
      key = "duplicate-key"
      ProcessedJob.register_idempotent!(key)
      result = ProcessedJob.register_idempotent!(key)
      expect(result).to be false
    end
  end
end