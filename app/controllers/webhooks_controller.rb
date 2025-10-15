# app/controllers/webhooks_controller.rb
class WebhooksController < ApplicationController
    skip_before_action :verify_authenticity_token
  
    def stripe
      payload = request.body.read
      sig_header = request.env['HTTP_STRIPE_SIGNATURE']
      endpoint_secret = ENV['STRIPE_ENDPOINT_SECRET']
  
      event = nil
      begin
        event = Stripe::Webhook.construct_event(payload, sig_header, endpoint_secret)
      rescue JSON::ParserError => e
        render json: { message: e }, status: 400 and return
      rescue Stripe::SignatureVerificationError => e
        render json: { message: e }, status: 400 and return
      end
  
      case event.type
      when 'payment_intent.succeeded'
        payment_intent = event.data.object
        service_request_id = payment_intent.metadata.service_request_id
        user_id = payment_intent.metadata.user_id
  
        service_request = ServiceRequest.find(service_request_id)
        user = User.find(user_id)
        UserMailer.payment_success(user, service_request).deliver_later
      end
  
      render json: { message: "success" }
    end
  end
  