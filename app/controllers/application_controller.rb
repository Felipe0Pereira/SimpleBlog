class ApplicationController < ActionController::Base
  allow_browser versions: :modern
  stale_when_importmap_changes

  helper_method :current_user, :authenticated?

  def current_user
    @current_user = @current_user || User.find_by(id: session[:user_id])
  end

  def authenticated?
    current_user.present?
  end
end