class Api::V1::User::SessionsController < Api::V1::User::AppController
  def sign_in
    user = User.find_by_email(params[:user][:email])
    raise ZKError.new("User Not Found") if user.blank?
    if user.valid_password?(params[:user][:password])
      render json:{sucess:true,user:user.as_json_with_jwt}
    else
      raise ZKAuthenticationError.new("Invalid email or password")
    end
    
  end

  def sign_out
  end

  def me
    current_user
  end
end
