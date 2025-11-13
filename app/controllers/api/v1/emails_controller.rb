module Api
  module V1
    class EmailsController < ApplicationController
      # Cette ligne est supprimée car verify_authenticity_token 
      # n'existe pas dans ActionController::API
      
      def create
        # Validation des paramètres
        unless params[:to] && params[:subject] && params[:body]
          return render json: { 
            error: 'Paramètres manquants: to, subject, body' 
          }, status: :unprocessable_entity
        end
        
        # Création du job d'email
        email_job = EmailJob.create!(
          to_address: params[:to],
          subject: params[:subject],
          body: params[:body]
        )
        
        # Lancement du traitement asynchrone
        IdempotentEmailJob.perform_later(email_job.id)
        
        render json: { 
          status: 'success', 
          job_id: email_job.id,
          idempotency_key: email_job.idempotency_key,
          message: 'Email en cours de traitement'
        }, status: :accepted
        
      rescue ActiveRecord::RecordInvalid => e
        render json: { error: e.message }, status: :unprocessable_entity
      rescue => e
        Rails.logger.error "Erreur création email: #{e.message}"
        render json: { error: 'Erreur interne du serveur' }, status: :internal_server_error
      end
      
      def status
        email_job = EmailJob.find_by(id: params[:id])
        
        if email_job
          render json: {
            job_id: email_job.id,
            status: email_job.status,
            created_at: email_job.created_at,
            updated_at: email_job.updated_at
          }
        else
          render json: { error: 'Job non trouvé' }, status: :not_found
        end
      end
    end
  end
end