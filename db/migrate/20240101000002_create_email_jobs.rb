class CreateEmailJobs < ActiveRecord::Migration[7.0]
  def change
    create_table :email_jobs do |t|
      t.string :to_address, null: false
      t.string :subject, null: false
      t.text :body, null: false
      t.string :idempotency_key
      t.integer :status, default: 0, null: false
      t.string :error_message
      
      t.timestamps
    end
    
    add_index :email_jobs, :idempotency_key, unique: true
    add_index :email_jobs, :status
  end
end