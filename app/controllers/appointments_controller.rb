class AppointmentsController < ApplicationController
    before_action :authenticate_user!
    before_action :set_appointment, only: [:edit, :update, :destroy]
  
    # Affiche la liste des rendez-vous de l'utilisateur
    def index
      @appointments = current_user.appointments.order(date: :asc)
    end
  
    # Formulaire pour créer un nouveau rendez-vous
    def new
      @appointment = current_user.appointments.new
    end
  
    # Création d'un rendez-vous
    def create
      @appointment = current_user.appointments.new(appointment_params)
      @appointment.status ||= "pending" # statut par défaut
  
      if @appointment.save
        redirect_to my_appointments_path, notice: "✅ Votre rendez-vous a bien été créé."
      else
        flash.now[:alert] = @appointment.errors.full_messages.join(", ")
        render :new, status: :unprocessable_entity
      end
    end
  
    # Formulaire pour éditer un rendez-vous
    def edit
    end
  
    # Mise à jour d'un rendez-vous
    def update
      if @appointment.update(appointment_params)
        redirect_to my_appointments_path, notice: "✅ Rendez-vous mis à jour."
      else
        flash.now[:alert] = @appointment.errors.full_messages.join(", ")
        render :edit, status: :unprocessable_entity
      end
    end
  
    # Suppression d'un rendez-vous
    def destroy
      @appointment.destroy
      redirect_to my_appointments_path, notice: "🗑️ Rendez-vous annulé."
    end
  
    private
  
    # Récupère le rendez-vous de l'utilisateur
    def set_appointment
      @appointment = current_user.appointments.find(params[:id])
    end
  
    # Permet uniquement les champs autorisés
    def appointment_params
      permitted = params.require(:appointment).permit(:date, :location, :status, :description)
      permitted[:status] = permitted[:status].downcase if permitted[:status].present?
      permitted
    end
  end
  
  
  
  
  