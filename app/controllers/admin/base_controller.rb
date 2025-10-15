# app/controllers/admin/base_controller.rb
class Admin::BaseController < ApplicationController
    before_action :authenticate_user!
    before_action :verify_admin
  
    private
  
    def verify_admin
      unless current_user&.admin?
        redirect_to root_path, alert: "⛔ Accès refusé : vous n’êtes pas administrateur."
      end
    end
  end
  