class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
  # Before any action, execute the following methods tp ensure the application is secure
  before_action :configure_permitted_parameters, if: :devise_controller?

  protected

  # Configure the parameters that are permitted for account updates
  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:account_update, keys: [ :avatar ])
  end
end
