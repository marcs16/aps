class ApplicationController < ActionController::Base
  protect_from_forgery with: :exception

  before_action :get_browser_language
  before_action :configure_permitted_parameters, if: :devise_controller?

  add_flash_types :success, :danger, :info

  rescue_from CanCan::AccessDenied do
    denied = t('app_common.notification.no_access')

    respond_to do |format|
      format.html { redirect_to root_path, danger: denied }
      format.json { render json: denied.to_json, status: :forbidden }
    end
  end

  protected

  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(
      :sign_up,
      keys: [
        :full_name,
        :email,
        :type_of_id,
        :number_of_id,
        :position,
        :date_of_birth,
        :working_since,
        :telephone
      ]
    )
  end

  def current_language
    @current_language = session[:selected_language]
  end

  private

  def get_browser_language
    session[:selected_language] ||= supported_browser_language
    I18n.locale = session[:selected_language]
  rescue StandardError
    session[:selected_language] = I18n.default_locale
    I18n.locale = I18n.default_locale
  end

  def supported_browser_language
    abbreviation = request.env['HTTP_ACCEPT_LANGUAGE']
                          .to_s
                          .split(',')
                          .first
                          .to_s
                          .split(';')
                          .first
                          .to_s
                          .tr('-', '_')

    return abbreviation if Language.exists?(abbreviation: abbreviation)

    I18n.default_locale
  end
end
