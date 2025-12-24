class Api::V1::User::AppController <  Api::V1::AppController
  before_action: set_curent_user_from_header
  
  def set_curent_user_from_header
      # @current_user
  end
  
  def current_user
    @current_user ||= User.find_by(id: session[:user_id])
  end

end
