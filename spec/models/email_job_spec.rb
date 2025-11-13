require 'rails_helper'

RSpec.describe EmailJob, type: :model do
  it 'est valide avec des attributs valides' do
    email_job = build(:email_job)
    expect(email_job).to be_valid
  end
  
  it 'génère une clé idempotence avant création' do
    email_job = create(:email_job)
    expect(email_job.idempotency_key).not_to be_nil
  end
  
  it 'a un statut pending par défaut' do
    email_job = EmailJob.new
    expect(email_job.status).to eq('pending')
  end
end