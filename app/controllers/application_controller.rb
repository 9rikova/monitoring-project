class ApplicationController < ActionController::API
  def current_user
    @current_user ||= User.all.sample
  end
end
