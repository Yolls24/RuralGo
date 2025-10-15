class ServiceRequestsController < ApplicationController
  before_action :authenticate_user!, only: [:new, :create]

  def index
    @service_requests = ServiceRequest.all
    @user_lat = current_user.latitude if current_user
    @user_lon = current_user.longitude if current_user
  end

  def new
    @service_request = ServiceRequest.new
  end

  def create
    if @service_request.save
      UserMailer.service_created(current_user, @service_request).deliver_later
      redirect_to service_requests_path, notice: "Service créé avec succès ! Un mail de confirmation a été envoyé."
    else
      render :new
    end
    
  end

  private

  def service_request_params
    params.require(:service_request).permit(:title, :description, :price, :latitude, :longitude)
  end
end

