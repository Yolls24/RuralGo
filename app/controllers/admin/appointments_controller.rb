module Admin
    class AppointmentsController < ApplicationController
      before_action :authenticate_user!
      before_action :ensure_admin!
      before_action :set_appointment, only: [:edit, :update, :destroy]
  
      # Affiche tous les rendez-vous (optionnellement filtrés par statut)
      def index
        @appointments = Appointment.order(date: :asc)
        if params[:status].present?
          @appointments = @appointments.where(status: params[:status])
        end
  
        # Stats pour le dashboard
        @appointments_by_status = Appointment.group(:status).count
      end
  
      # Formulaire pour éditer un rendez-vous
      def edit; end
  
      # Mise à jour d’un rendez-vous
      def update
        if @appointment.update(admin_appointment_params)
          redirect_to admin_appointments_path, notice: "✅ Rendez-vous mis à jour."
        else
          flash.now[:alert] = @appointment.errors.full_messages.join(", ")
          render :edit, status: :unprocessable_entity
        end
      end
  
      # Suppression d’un rendez-vous
      def destroy
        @appointment.destroy
        redirect_to admin_appointments_path, notice: "🗑️ Rendez-vous annulé."
      end
  
      private
  
      def set_appointment
        @appointment = Appointment.find(params[:id])
      end
  
      def ensure_admin!
        redirect_to root_path, alert: "🚫 Accès refusé" unless current_user.admin?
      end
  
      def admin_appointment_params
        params.require(:appointment).permit(:date, :location, :status, :description)
      end
    end
  end
  
  