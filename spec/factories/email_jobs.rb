FactoryBot.define do
  factory :email_job do
    to_address { "test@example.com" }
    subject { "Email de test" }
    body { "Ceci est un email de test" }
  end
end