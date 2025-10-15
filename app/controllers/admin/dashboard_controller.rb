# app/controllers/admin/dashboard_controller.rb
class Admin::DashboardController < Admin::BaseController
  def index
    @users_count = User.count
    @appointments_count = Appointment.count
    @service_requests_count = ServiceRequest.count
  end
end


