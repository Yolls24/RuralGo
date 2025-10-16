class Admin::UsersController < ApplicationController
    before_action :authenticate_user!
    before_action :authorize_admin!
  
    # GET /admin/users
    def index
      @users = User.order(created_at: :desc)
    end
  
    # GET /admin/users/:id
    def show
      @user = User.find(params[:id])
    end
  
    # Optionnel : edit / update / destroy
    def edit
      @user = User.find(params[:id])
    end
  
    def update
      @user = User.find(params[:id])
      if @user.update(user_params)
        redirect_to admin_users_path, notice: "Utilisateur mis à jour"
      else
        render :edit, status: :unprocessable_entity
      end
    end
  
    def destroy
      @user = User.find(params[:id])
      @user.destroy
      redirect_to admin_users_path, notice: "Utilisateur supprimé"
    end
  
    private
  
    def authorize_admin!
      redirect_to root_path, alert: "❌ Accès interdit" unless current_user.admin?
    end
  
    def user_params
      params.require(:user).permit(:name, :email, :admin)
    end
  end
  