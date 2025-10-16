class Admin::DashboardController < ApplicationController
  before_action :authenticate_user!
  before_action :authorize_admin!

  def index
    # Nombre total d'utilisateurs
    @users_count = User.count

    # Nombre total de rendez-vous
    @appointments_count = Appointment.count
    # Stats des rendez-vous par statut
    @appointments_by_status = Appointment.group(:status).count

    # Nombre total de demandes de service
    @service_requests_count = ServiceRequest.count
    # Stats des demandes de service par statut
    @service_requests_by_status = ServiceRequest.group(:status).count
  end

  private

  def authorize_admin!
    redirect_to root_path, alert: "❌ Accès interdit" unless current_user.admin?
  end
end



