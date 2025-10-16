module Admin
    class ServiceRequestsController < ApplicationController
      before_action :authenticate_user!
      before_action :ensure_admin!
      before_action :set_service_request, only: [:edit, :update, :destroy]
  
      # Affiche toutes les demandes de service (optionnellement filtrées par statut)
      def index
        @service_requests = ServiceRequest.order(created_at: :desc)
        if params[:status].present?
          @service_requests = @service_requests.where(status: params[:status])
        end
  
        # Stats pour le dashboard
        @service_requests_by_status = ServiceRequest.group(:status).count
      end
  
      # Formulaire pour éditer une demande de service
      def edit; end
  
      # Mise à jour d’une demande de service
      def update
        if @service_request.update(admin_service_request_params)
          redirect_to admin_service_requests_path, notice: "✅ Demande de service mise à jour."
        else
          flash.now[:alert] = @service_request.errors.full_messages.join(", ")
          render :edit, status: :unprocessable_entity
        end
      end
  
      # Suppression d’une demande de service
      def destroy
        @service_request.destroy
        redirect_to admin_service_requests_path, notice: "🗑️ Demande de service supprimée."
      end
  
      private
  
      def set_service_request
        @service_request = ServiceRequest.find(params[:id])
      end
  
      def ensure_admin!
        redirect_to root_path, alert: "🚫 Accès refusé" unless current_user.admin?
      end
  
      def admin_service_request_params
        params.require(:service_request).permit(:title, :description, :price, :status)
      end
    end
  end
  
  