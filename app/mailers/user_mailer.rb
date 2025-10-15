class UserMailer < ApplicationMailer
    default from: 'no-reply@ruralgo.com'
  
    def service_created(user, service_request)
      @user = user
      @service_request = service_request
      mail(to: @user.email, subject: "Votre service a été publié avec succès !")
    end
  
    def payment_success(user, service_request)
      @user = user
      @service_request = service_request
      mail(to: @user.email, subject: "Paiement reçu pour votre service")
    end
  end
  