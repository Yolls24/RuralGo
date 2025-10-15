class PaymentsController < ApplicationController
  before_action :authenticate_user!

  def create
    service_request = ServiceRequest.find(params[:service_request_id])

    payment_intent = Stripe::PaymentIntent.create(
      amount: (service_request.price * 100).to_i, # montant en centimes
      currency: 'eur',
      metadata: { service_request_id: service_request.id, user_id: current_user.id }
    )

    render json: { client_secret: payment_intent.client_secret }
  end
end



