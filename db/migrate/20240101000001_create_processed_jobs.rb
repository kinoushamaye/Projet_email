class CreateProcessedJobs < ActiveRecord::Migration[7.0]
  def change
    create_table :processed_jobs do |t|
      t.string :idempotency_key, null: false
      t.datetime :processed_at, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      
      t.timestamps
    end
    
    add_index :processed_jobs, :idempotency_key, unique: true
    add_index :processed_jobs, :processed_at
  end
end