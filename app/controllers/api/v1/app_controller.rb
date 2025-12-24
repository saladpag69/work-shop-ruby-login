class Api::V1::AppController < ApplicationController
   rescue_from ZKError, with: :handle_400
   rescue_from ZKAuthenticationError, with: :handle_401
   
   def handle_400(exception)
     render json: { success: false, error: exception.message }, status: :bad_request and return
   end
   
   def handle_401(exception)
     render json: { success: false, error: exception.message }, status: :unauthorized and return
   end
end
